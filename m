From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Tue, 28 May 2024 19:36:23 +0000
Message-ID: <309064.rc1617804002@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1591114048@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1591114048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1617804002
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckstation/package.nix b/pkgs/by-name/du/duckstation/package.nix
> @@ -1,35 +1,42 @@
> [...]
> +  stdenv,
> +  substituteAll,
> +  vulkan-loader,
> +  wayland,
>  }:
> -
> +let
> +  inherit (qt6)

Oh yeah the cross compilation is a good argument. Recently the qt docs [have been updated](https://github.com/NixOS/nixpkgs/pull/287169) by @K900 (also ping @Aleksanaa and @eclairevoyant) to avoid recommending `qt6.callPackage`, but the cross compilation argument never came up.

There is in fact still a way to use `qt6.callPackage` with `pkgs/by-name`, but you need to nest it:

```nix
# pkgs/by-name/fo/foo/package.nix
{ qt6 }:
qt6.callPackage (
  { qtbase, stdenv }:
  stdenv.mkDerivation { ... }
) { }
```
