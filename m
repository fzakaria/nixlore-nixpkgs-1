From: "O8888" <O8888@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] figma-linux: add NIXOS_OZONE_WL workaround
Date: Sun, 12 May 2024 11:27:37 +0000
Message-ID: <309406.rc1597617382@nixpkgs.nixlore.dev>
In-Reply-To: <309406.rc1597616860@nixpkgs.nixlore.dev>
References: <309406@nixpkgs.nixlore.dev> <309406.rc1597616860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309406#discussion_r1597617382
X-GitHub-Login: O8888
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma-linux/default.nix b/pkgs/applications/graphics/figma-linux/default.nix
> @@ -17,7 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-9UfyCqgsg9XAFyZ7V7TogkQou4x+ixFUfjXZ1/qlDmA=";
>    };
>  
> -  nativeBuildInputs = [ autoPatchelfHook dpkg wrapGAppsHook3 ];
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +    makeWrapper

```
{ pkgs
, lib
, stdenv
, fetchurl
, autoPatchelfHook
, dpkg
, wrapGAppsHook3
, makeWrapper
, ...
}: {
  ...
}
```
