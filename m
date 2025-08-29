From: "Xnyle" <Xnyle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Fri, 29 Aug 2025 10:19:28 +0000
Message-ID: <288037.c3236524720@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3236524720
X-GitHub-Login: Xnyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kbrowder @bornav @thedaringdev 

First of all TYVM for this issue, helped me after wasting 1 day with outdated documentation to get gpu running in k3s.

For everyone that comes after, I want to add:

Even the doc on generic-cdi-plugin is now outdated.

They try to use the native containerd version instead of k3s bundled one, but the config they provide is not working as is at least in 25.05. You'd then also have to configure networks for containerd as you do with k3s,... anyway. it's all not needed anymore.

Also the 
```
Restart k3s service and validate drivers have been detected
grep nvidia /var/lib/rancher/k3s/agent/etc/containerd/config.toml
```

is misleading. There can't be anything in there to check when you go the CDI/Operator route unless it's a remnant of an old config.

If you have k3s running, all you need now is:

```
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    nvidiaSettings = true;
  };

  services.xserver = {
    enable = false;
    videoDrivers = [ "nvidia" ];
  };

  nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
    "nvidia-x11"
    "nvidia-settings"
  ];
```
for hardware setup (hardware.nvidia.datacenter still broken atm, so services.xserver hack needed)
```
  hardware.nvidia-container-toolkit.enable = true;
  hardware.nvidia-container-toolkit.mount-nvidia-executables = true; 

  environment.systemPackages = with pkgs; [
    nvidia-container-toolkit 
  ];
```
for k3s / container toolkit.

And then just kubectl apply the [OlfillasOdikno/generic-cdi-plugin](https://github.com/OlfillasOdikno/generic-cdi-plugin) daemonset, ignore the nixos config there.

Label your node with 

```
kind: Node
apiVersion: v1
metadata:
  labels:
    nixos-nvidia-cdi: enabled
```

Run any pod/container with 

```
apiVersion: v1
kind: Pod
spec:
  containers:
  - resources:
      requests:
        nvidia.com/gpu-all: "1"

```

And be happy, the daemon will do the CDI heavy lifting for you.
