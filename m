From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: can't create a VM with UEFI firmware
Date: Fri, 12 Jul 2024 02:18:29 +0000
Message-ID: <318079.c2224304027@nixpkgs.nixlore.dev>
In-Reply-To: <318079@nixpkgs.nixlore.dev>
References: <318079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318079#issuecomment-2224304027
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered this as well. I was able to work around it by adding `qemu` to my `environment.systemPackages` and the following snippet to my nixos config (longer explanation [here](https://github.com/NixOS/nixpkgs/issues/115996#issuecomment-2224296279)):

```nix
systemd.tmpfiles.rules =
  let
    firmware =
      pkgs.runCommandLocal "qemu-firmware" { } ''
        mkdir $out
        cp ${pkgs.qemu}/share/qemu/firmware/*.json $out
        substituteInPlace $out/*.json --replace ${pkgs.qemu} /run/current-system/sw
      '';
  in
  [ "L+ /var/lib/qemu/firmware - - - - ${firmware}" ];
```
