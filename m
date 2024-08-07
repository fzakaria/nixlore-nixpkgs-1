From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Autologin broken with Plasma6 on Nvidia
Date: Wed, 07 Aug 2024 05:15:49 +0000
Message-ID: <295218.c2272634010@nixpkgs.nixlore.dev>
In-Reply-To: <295218@nixpkgs.nixlore.dev>
References: <295218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295218#issuecomment-2272634010
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. Having a similar issue but on a AMD integrated graphics laptop with a static text cursor on a black screen. Checking `journalctl` suggests my user logged in with its services starting. Though if I boot into target `multi-user.target` then isolate into `graphical.target`, it works correctly.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11pre661606.d04953086551`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Auto-start configuration
```nix
{ config, pkgs, lib, ... }:
{
  services.displayManager.sddm.autoLogin = {
    enable = true;
    user = "jarrod";
  };
}

```

Graphical configuration:
```nix
# GPU Accelerated Computing
{ config, pkgs, ...}:

{

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
      amdvlk
    ];
    extraPackages32 = with pkgs; [
      driversi686Linux.amdvlk
    ];
  };


  hardware.amdgpu = {
    opencl.enable = true;
    initrd.enable = true;
  };

  systemd.tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
  ];
}
```
