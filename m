From: "kbrowder" <kbrowder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 05 Aug 2025 02:42:25 +0000
Message-ID: <288037.c3153078086@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3153078086
X-GitHub-Login: kbrowder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, so this may not be the best place for this but I've gotten the basic k3s nvidia runtime support with nixos 25.05-ish (such that nbody works); there's few issues compared to the wiki, but here's the jist outside of the basic k3s setup (and the runtime class configuration on the wiki):
```nix
  hardware.nvidia-container-toolkit = {
    enable = true;
    package = unstable.nvidia-container-toolkit;
  };
  
  services.k3s.containerdConfigTemplate = ''
{{ template "base" . }}

[plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia]
  privileged_without_host_devices = false
  runtime_engine = ""
  runtime_root = ""
  runtime_type = "io.containerd.runc.v2"

[plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
  BinaryName = "${lib.getOutput "tools" config.hardware.nvidia-container-toolkit.package}/bin/nvidia-container-runtime"
'';

systemd.services.k3s.path = [ "${lib.getBin unstable.libnvidia-container}" "${lib.getBin config.hardware.nvidia-container-toolkit.package}" ];
```

So the first issue is that the container config template's BinaryName for nvidia-container-runtime is not located in /run/current-system/sw/bin, i don't think libnvidia-container's tools are either (at least not on unstable).  It actually may not need to be set given...

The second issue is that libnvidia-container needs to be added to the k3s services path, may as well ad nvidia-container-toolkit there as well.

The third issue is that in nixos 25.05 libnvidia-container and nvidia-container-toolkit don't match; unstable seems to have this resolved, so i swapped to using that (on 25.05 you get `Error: failed to create containerd task: failed to create shim task: OCI runtime create failed: runc create failed: unable to start container process: error during container init: error running hook #0: error running hook: exit status 1, stdout: , stderr: Auto-detected mode as 'legacy'
nvidia-container-cli configure: unrecognized option '--cuda-compat-mode=ldconfig'
Try `nvidia-container-cli configure --help' or `nvidia-container-cli configure` in the container)

Anyways with the bit of nix code above nvcr.io/nvidia/k8s/cuda-sample:nbody gives:
```
NOTE: The CUDA Samples are not meant for performance measurements. Results may vary when GPU Boost is enabled.

> Windowed mode
> Simulation data stored in video memory
> Single precision floating point simulation
> 1 Devices used for simulation
GPU Device 0: "Turing" with compute capability 7.5

> Compute 7.5 CUDA device: [NVIDIA GeForce RTX 2080 Ti]
69632 bodies, total time for 10 iterations: 133.596 ms
= 362.931 billion interactions per second
= 7258.618 single-precision GFLOP/s at 20 flops per interaction
```
I'll do some more testing soon but it looks kindof good so far.
