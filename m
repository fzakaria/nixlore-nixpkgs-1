From: "bornav" <bornav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: GPU Passthrough for Nvidia / AMD / Intel
Date: Tue, 02 Sep 2025 12:21:32 +0000
Message-ID: <288037.c3245093144@nixpkgs.nixlore.dev>
In-Reply-To: <288037@nixpkgs.nixlore.dev>
References: <288037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288037#issuecomment-3245093144
X-GitHub-Login: bornav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Xnyle  i tried the steps you described above with generic cdi plugin, but it's not assigning it at all, did you miss a step of what you did, or do you have your nix repo public, since ether the generic plugin does not work or 
something else is missing here
```
{ config, lib, host, inputs, pkgs, pkgs-unstable, ... }:
{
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
  hardware.nvidia-container-toolkit.enable = true;
  hardware.nvidia-container-toolkit.mount-nvidia-executables = true; 
  environment.systemPackages = with pkgs; [
    nvidia-container-toolkit 
  ];
}
```
ps the generic-cdi is assigning gpu limits but with request/limit on a pod it is not mapped to the pod, had the same behaviour year ago when i tried the gpu passtrough first time
