From: "thedaringdev" <thedaringdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Thu, 24 Jul 2025 17:55:38 +0000
Message-ID: <288037.c3114349276@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3114349276
X-GitHub-Login: thedaringdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi,
> 
> I am on:
> 
> ```
> $  k3s --version
> k3s version v1.32.3+k3s1 (079ffa8d)
> go version go1.24.2
> 
> $ sudo crictl version
> Version:  0.1.0
> RuntimeName:  containerd
> RuntimeVersion:  2.0.4+unknown
> RuntimeApiVersion:  v1
> ```
> 
> but the `nvidia-device-plugin` fails:
> 
> ```
> main.go:356] Retrieving plugins.
> factory.go:112] Incompatible strategy detected auto
> factory.go:113] If this is a GPU node, did you configure the NVIDIA Container Toolkit?
> factory.go:114] You can check the prerequisites at: https://github.com/NVIDIA/k8s-device-plugin#prerequisites
> factory.go:115] You can learn how to set the runtime at: https://github.com/NVIDIA/k8s-device-plugin#quick-start
> factory.go:116] If this is not a GPU node, you should set up a toleration or nodeSelector to only deploy this plugin on GPU nodes
> main.go:173] error starting plugins: error getting plugins: unable to create plugins: failed to construct resource managers: invalid device discovery strategy
> ```
> 
> How did you manage to make it work?

What worked for me is:

1. Install the [generic-gpu-plugin](https://github.com/OlfillasOdikno/generic-cdi-plugin).
2.  Configure nix
  ```nix
    services.k3s.enable = true;
    services.k3s.role = "server";
    services.k3s.extraFlags = toString [
      # "--debug" # Optionally add additional args to k3s
    ];

    hardware.graphics.enable = true;
    hardware.graphics.enable32Bit = true;
    nixpkgs.config.nvidia.acceptLicense = true;
    hardware.nvidia.datacenter.enable = true;
    hardware.nvidia-container-toolkit.enable = true;
  ```
3.  Restart `k3s service` and validate drivers have been detected
  ```bash
  systemctl restart k3s
  grep nvidia /var/lib/rancher/k3s/agent/etc/containerd/config.toml
  # Output:
  # [plugins."io.containerd.grpc.v1.cri".containerd.runtimes.nvidia.options]
  # BinaryName = "/nix/store/avkjvrcmac3qbw015k65bglg8wz4jmq7-nvidia-dc-565.57.01-6.12.33/lib/nvidia"
  ```
4. Label nodes
```bash
 kubectl label nodes node_name nixos-nvidia-cdi=enabled
```
I was able to validate by launching a hashcat pod as detailed in [generic-gpu-plugin](https://github.com/OlfillasOdikno/generic-cdi-plugin).
