From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Sat, 08 Mar 2025 22:25:56 +0000
Message-ID: <313013.rc1986167054@nixpkgs.nixlore.dev>
In-Reply-To: <313013.rc1721042321@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev> <313013.rc1721042321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#discussion_r1986167054
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelda64recomp/package.nix b/pkgs/by-name/ze/zelda64recomp/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  wrapGAppsHook3,
> +  z64decompress,
> +}:
> +
> +let
> +
> +  baseRom = requireFile {
> +    name = "mm.us.rev1.rom.z64";

can you lift `baseRom` into the call args section? e.g. 
```nix
{
  lib,
  SDL2,
  ...
  requireFile,
  mm64baserom ? null,
}:
let
  baseRom = if mm64baserom != null then mm64baserom else requireFile {
    ...
  };
...
```

this gives users the ability to provide their own baserom in whatever manner they prefer. for example, it would let me swap it out with `fetchzip` by just injecting my own `mm64baserom` expression into the package set like [this](https://git.uninsane.org/colin/nix-files/src/branch/master/pkgs/by-name/mm64baserom/package.nix).
