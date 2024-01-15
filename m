From: "XenGi" <XenGi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Obsidian requires Electron 25 now EOL
Date: Mon, 15 Jan 2024 17:02:20 +0000
Message-ID: <273611.c1892524059@nixpkgs.nixlore.dev>
In-Reply-To: <273611@nixpkgs.nixlore.dev>
References: <273611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273611#issuecomment-1892524059
X-GitHub-Login: XenGi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case this is useful to anyone else, this is the workaround I’m using:
> 
> ```nix
> obsidian = throwIf (versionOlder "1.4.16" obsidian.version) "Obsidian no longer requires EOL Electron" (
>   obsidian.override {
>     electron = electron_25.overrideAttrs (_: {
>       preFixup = "patchelf --add-needed ${libglvnd}/lib/libEGL.so.1 $out/bin/electron"; # NixOS/nixpkgs#272912
>       meta.knownVulnerabilities = [ ]; # NixOS/nixpkgs#273611
>     });
>   }
> );
> ```

How do I use this in my nix config? I'm installing obsidian via home-manager (`home.packages = [pkgs.obsidian]`).

---

Got it to work:

```nix
{ config, pkgs, lib, ... }:

let
  obsidian = lib.throwIf (lib.versionOlder "1.4.16" pkgs.obsidian.version) "Obsidian no longer requires EOL Electron" (
    pkgs.obsidian.override {
      electron = pkgs.electron_25.overrideAttrs (_: {
        preFixup = "patchelf --add-needed ${pkgs.libglvnd}/lib/libEGL.so.1 $out/bin/electron"; # NixOS/nixpkgs#272912
        meta.knownVulnerabilities = [ ]; # NixOS/nixpkgs#273611
      });
    }
  );
in
{
  home.packages = [ obsidian ];
}
```
