From: "yellowhat" <yellowhat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nvidia-container-toolkit: minor fixups
Date: Sun, 11 May 2025 07:53:22 +0000
Message-ID: <405919.c2869614247@nixpkgs.nixlore.dev>
In-Reply-To: <405919@nixpkgs.nixlore.dev>
References: <405919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405919#issuecomment-2869614247
X-GitHub-Login: yellowhat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the contribution @christoph-heiss! In general, it LGTM. Can you share the configuration you had to add to register the new runtime in k3s and how you deployed the k8s-device-plugin? I would be glad to reproduce, document it and possibly improve the NixOS logic to do this automatically.

I have just tried with:
```nix
...
  inputs = {
    nixpkgs.url = "github:christoph-heiss/nixpkgs/fix-nvidia-ctk";
  };
...
```
```nix
  services = {
    k3s = {
      enable = true;
      containerdConfigTemplate = ''
        {{ template "base" . }}

        [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
          runtime_engine = ""
          runtime_root = ""
          runtime_type = "io.containerd.runc.v2"
        [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
          SystemdCgroup = true
          BinaryName = "${pkgs.nvidia-container-toolkit.tools}/bin/nvidia-container-runtime"
      '';
      autoDeployCharts = {
        nvidia-device-plugin = {
          name = "nvidia-device-plugin";
          repo = "https://nvidia.github.io/k8s-device-plugin";
          version = "0.17.1";
          hash = "sha256-VCzkUc5dRhHfAJWeYcVji33ur2XBPa8DkU1GiPlK5VU=";
          targetNamespace = "kube-system";
          values = {
            # For simplicity, remove affinity
            affinity = null;
          };
        };
...
```
but `nvidia-device-plugin`  Crashloops with:
```
$ kubectl logs -n kube-system nvidia-device-plugin-8msrw
Error from server: Get "https://<ip>:10250/containerLogs/kube-system/nvidia-device-plugin-8msrw/nvidia-device-plugin-ctr": proxy error from 127.0.0.1:6443 while dialing <ip>:10250, code 502: 502 Bad Gateway
```
## Update

Setting `runtimeClassName` for the `nvidia-device-plugin` helm chart:
```nix
      autoDeployCharts = {
        nvidia-device-plugin = {
          name = "nvidia-device-plugin";
          repo = "https://nvidia.github.io/k8s-device-plugin";
          version = "0.17.1";
          hash = "sha256-VCzkUc5dRhHfAJWeYcVji33ur2XBPa8DkU1GiPlK5VU=";
          targetNamespace = "kube-system";
          values = {
            runtimeClassName = "nvidia";
            affinity = null;
          };
        };
...
```
get:
```
State:       Waiting
 Reason:    RunContainerError
Last State:  Terminated
 Reason:    StartError
 Message:   failed to create containerd task: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: Auto-detected mode as 'legacy' nvidia-container-cli: initialization error: load library failed: libnvidia-ml.so.1: cannot open shared object file: no such file or directory    
```
