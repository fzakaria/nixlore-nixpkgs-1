From: "dcdq" <dcdq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 21 Oct 2025 02:43:55 +0000
Message-ID: <288037.c3424455664@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3424455664
X-GitHub-Login: dcdq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@dcdq](https://github.com/dcdq) Massive thanks for the investigation! Likewise I don't entirely understand how it all glues together but at least this seemingly answers my questions.
>
> I have multiple nodes with one gpu each, so afaict I can simply request `nvidia.com/gpu-0: "1"` or `nvidia.com/gpu-all: "1"` and I should be good.

So far so good here!
I've also tried the official nvidia plugin, and after mounting /nix/store and a few other iterative things, I got it working for vllm using the regular `nvidia.com/gpu: <count>` labeling:
```yml
apiVersion: v1
kind: Namespace
metadata:
  name: nvidia
---
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: nvidia-device-plugin
  namespace: nvidia
spec:
  selector:
    matchLabels:
      app.kubernetes.io/name: nvidia-device-plugin
  template:
    metadata:
      labels:
        app.kubernetes.io/name: nvidia-device-plugin
    spec:
      nodeSelector:
        gpu: "true"
      tolerations:
        - key: "nvidia.com/gpu"
          operator: "Exists"
          effect: "NoSchedule"
      containers:
        - name: nvidia-device-plugin-ctr
          image: nvcr.io/nvidia/k8s-device-plugin:v0.17.4
          args:
            - --fail-on-init-error=false
          securityContext:
            privileged: true
          terminationMessagePath: /tmp/termination-log
          terminationMessagePolicy: FallbackToLogsOnError
          env:
            - name: LD_LIBRARY_PATH
              value: /run/opengl-driver/lib
            - name: NVIDIA_VISIBLE_DEVICES
              value: all
            - name: NVIDIA_DRIVER_CAPABILITIES
              value: utility
          volumeMounts:
            - name: device-plugin
              mountPath: /var/lib/kubelet/device-plugins
            - name: nvidia-libs
              mountPath: /run/opengl-driver
              readOnly: true
            - name: nix-store
              mountPath: /nix/store
              readOnly: true
            - name: host-dev
              mountPath: /dev
              readOnly: true
          resources:
            requests:
              cpu: "50m"
              memory: "64Mi"
            limits:
              cpu: "200m"
              memory: "256Mi"
      volumes:
        - name: device-plugin
          hostPath:
            path: /var/lib/kubelet/device-plugins
            type: Directory
        - name: nvidia-libs
          hostPath:
            path: /run/opengl-driver
            type: Directory
        - name: nix-store
          hostPath:
            path: /nix/store
            type: Directory
        - name: host-dev
          hostPath:
            path: /dev
            type: Directory
```
This is of course in no way a recommendation, just some additional lore for anybody that finds it useful that has no prior experience with any of this. Also, the quickest way to learn on the internet is to go out and say some bizarrely incorrect stuff, so my hope is still that somebody could spare a few minutes of their gigabrain and explain all of the ways in which I'm sharing terrible information. The nixos config for the above to work is still unaltered from the `generic-cdi-plugin` approach:
```nix
  nixpkgs.config.cudaSupport = true;

  services.xserver = {
    enable = false;
    videoDrivers = [ "nvidia" ];
  };

  hardware = {
    nvidia = {
      open = true;
      nvidiaPersistenced = true;
      nvidiaSettings = true;
    };

    nvidia-container-toolkit = {
      enable = true;
      mount-nvidia-executables = true;
    };
  };

  systemd.services.nvidia-gpu-powerlimit = {
    description = "Set NVIDIA GPU power limit";
    wantedBy = [ "multi-user.target" ];
    after = [
      "nvidia-persistenced.service"
      "systemd-udev-settle.service"
    ];
    requires = [ "nvidia-persistenced.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = [
        "${config.hardware.nvidia.package.bin}/bin/nvidia-smi -pl 220"
      ];
    };
  };

  environment.systemPackages = with pkgs; [
    nvidia-container-toolkit
  ];
```
This exposes the gpu capabilities in k9s and such but you then have to manage gpu pinning with the usual `<CUDA/NVIDIA>_VISIBLE_DEVICES` per pod to get the same `gpu-<id>` functionality given by the `generic-cdi-plugin`. This goes against a lot or all of the purpose behind the nixos-related work on exposing the gpus and drivers deterministically and I'm sure other implications. But it was neat to see and plays along with broader tooling that expects this standard labeling strategy.
