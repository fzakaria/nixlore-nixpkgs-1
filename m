From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sun, 11 May 2025 11:20:31 +0000
Message-ID: <405919.c2869773734@nixpkgs.nixlore.dev>
In-Reply-To: <405919@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#issuecomment-2869773734
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share the configuration you had to add to register the new runtime in k3s and how you deployed the k8s-device-plugin?

Happy to!

It's a bit of an bigger deployment (currently 8-12 nodes, multi-master, multi-GPU, all nodes on `v1.32.3+k3s1`) with all the bells and whistles. 

The nodes are also pinned to Linux 6.13 currently, as 6.14+ causes some CPU lockups probably in conjuction with cilium, and run on a recent `nixos-unstable` pin (30-04-2025 as of now).

From a GPU node:
```
    containerRuntimeVersion: containerd://2.0.4+unknown                                                                                                                                                   
    kernelVersion: 6.13.12                                                                           
    kubeProxyVersion: v1.32.3+k3s1                                                                                                                                                                        
    kubeletVersion: v1.32.3+k3s1 
```

I've tried to put together everything relevant w.r.t NixOS configuration: 

```nix

  boot.kernel.sysctl = {
    # https://github.com/NVIDIA/libnvidia-container/issues/176
    # defaults to 0, but needed on hardened configurations which 
    # might set `net.core.bpf_jit_harden = 2`.
    "net.core.bpf_jit_harden" = 1;
  };

  boot.initrd.kernelModules = [ "nvidia" ];
  boot.extraModulePackages = [ config.hardware.nvidia.package ];

  hardware.nvidia = {
    modesetting.enable = true;
    powerManagement.enable = false;
    open = false;
    nvidiaSettings = false;
    nvidiaPersistenced = true;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];

  nixpkgs.config = {
    nvidia.acceptLicense = true;
    allowUnfreePredicate =
      pkg:
      builtins.elem (lib.getName pkg) [
        "nvidia-x11"
        "nvidia-persistenced"
      ];
  };

  services.k3s.containerdConfigTemplate = ''
    {{ template "base" . }}

    [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
      # privileged_without_host_devices = false
      runtime_type = "io.containerd.runc.v2"

    [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
      BinaryName = "${pkgs.nvidia-container-toolkit.tools}/bin/nvidia-container-runtime"
      SystemdCgroup = true
  '';

  hardware.nvidia-container-toolkit.enable = true;

  environment.systemPackages = with pkgs; [ nvidia-container-toolkit ];
```

When using cilium, don't forget
```yaml
    containerRuntime:
      integration: containerd
```
in its config file (never tried with other runtimes, fwiw).

Our k8s-device-plugin configuration:

```yaml
---
apiVersion: helm.toolkit.fluxcd.io/v2
kind: HelmRelease
metadata:
  name: nvidia-device-plugin
  namespace: nvidia
spec:
  interval: 6h
  chart:
    spec:
      chart: nvidia-device-plugin
      version: "0.17.1"
      sourceRef:
        kind: HelmRepository
        name: nvidia-device-plugin
        namespace: nvidia
      interval: 6h
  values:
    runtimeClassName: nvidia
    gfd:
      enabled: true
    config:
      default: default
      map:
        default: |-
          version: v1
          sharing:
            timeSlicing:
              failRequestsGreaterThanOne: true
              resources:
              - name: nvidia.com/gpu
                replicas: 10
    affinity:
      nodeAffinity:
        requiredDuringSchedulingIgnoredDuringExecution:
          nodeSelectorTerms:
            - matchExpressions:
                - key: feature.node.kubernetes.io/pci-10de_2684.present
                  operator: In
                  values:
                    - "true"
            - matchExpressions:
                - key: feature.node.kubernetes.io/pci-10de_15f8.present
                  operator: In
                  values:
                    - "true"
            - matchExpressions:
                - key: feature.node.kubernetes.io/pci-10de_1023.present
                  operator: In
                  values:
                    - "true"

    nfd:
      worker:
        config:
          core:
            featureSources:
              - pci
              - system
            labelSources:
              - pci
              - system
          sources:
            pci:
              deviceClassWhitelist:
                - "02"
                - "0200"
                - "0207"
                - "0300"
                - "0302"
              deviceLabelFields:
                - vendor
                - device
```

For completeness, the (GPU) nodes should have labels like this:
```yaml
  labels:
    feature.node.kubernetes.io/pci-10de_2684.present: "true"                                         
    feature.node.kubernetes.io/pci-1234_1111.present: "true"                                                                                                                                              
    feature.node.kubernetes.io/pci-1af4_1000.present: "true"    
```

.. and k8s-device-plugin should also set appropriate annotations on the (GPU) nodes:
```yaml
  annotations:
    nfd.node.kubernetes.io/feature-labels: pci-10de_2684.present,pci-1234_1111.present,pci-1af4_1000.present,system-os_release.ID,system-os_release.VERSION_ID,system-os_release.VERSION_ID.major,system-os_release.VERSION_ID.minor
```

Not really relevant probably, but we also taint GPU nodes to only receive ML workloads:
```yaml
  taints:                                                                                            
  - effect: PreferNoSchedule                 
    key: type                                                                                                                                                                                             
    value: ml      
``` 

If I missed something, do not hestitate to ask!
