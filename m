From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immersed-vr from unstable fails to run
Date: Fri, 08 Dec 2023 21:53:35 +0000
Message-ID: <267408.c1847889141@nixpkgs.nixlore.dev>
In-Reply-To: <267408@nixpkgs.nixlore.dev>
References: <267408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267408#issuecomment-1847889141
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have confirmed that error on my machine. However, I don't think that error is directly related to NixOS. One of those errors can be resolved by writing the following to `configuration.nix` and running `nixos-rebuild switch`
```
  boot = {
    extraModulePackages = with config.boot.kernelPackages; [
      v4l2loopback.out
    ];
    kernelModules = [
      "v4l2loopback"
    ];
    extraModprobeConfig = ''
      options v4l2loopback exclisive_caps=1 card_label="Virtual Camera"
    '';
```
So I assume that one of the errors, `Virtual camera device is not found at /dev/video0`, is something that cannot be resolved by the `nix-shell` command.

But I don't know how to resolve the other error... It seems to be solved by editing the `configuration.nix` as well...

My environment is here by running `nix-shell -p nix-info --run  "nix-info -m"`
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1209.933d7dc15509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
