From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] papers: 45.0-unstable-2024-03-27 -> 46.2
Date: Sat, 22 Jun 2024 19:39:59 +0000
Message-ID: <320100.rc1649778459@nixpkgs.nixlore.dev>
In-Reply-To: <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev> <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100#discussion_r1649778459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
> @@ -99,14 +97,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString (
> +    stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "16"
> +  ) "-Wno-error=incompatible-function-pointer-types";
> +
>    preFixup = ''
> -    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share")
> +    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "${shared-mime-info}/share" --prefix PATH : "$out/bin")

```suggestion
    gappsWrapperArgs+=(
      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
      # Required to open multiple files.
      # https://gitlab.gnome.org/GNOME/Incubator/papers/-/issues/176
      --prefix PATH : "$out/bin"
    )
```
