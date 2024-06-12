From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: fix wayland - remove legacy build, add deps
Date: Wed, 12 Jun 2024 16:05:10 +0000
Message-ID: <315205.rc1636745330@nixpkgs.nixlore.dev>
In-Reply-To: <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
References: <315205@nixpkgs.nixlore.dev> <315205.patch.aefaf8f50bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315205#discussion_r1636745330
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
> @@ -60,7 +66,7 @@ stdenv.mkDerivation rec {
>      make -j $NIX_BUILD_CORES -C csvexport/build/unix release
>      make -j $NIX_BUILD_CORES -C import-chrome/build/unix release
>      make -j $NIX_BUILD_CORES -C library/unix release
> -    make -j $NIX_BUILD_CORES -C profiler/build/unix release LEGACY=1
> +    make -j $NIX_BUILD_CORES -C profiler/build/unix release ${if withWayland then "" else "LEGACY=1"}

This should only affect Linux builds:

```suggestion
    make -j $NIX_BUILD_CORES -C profiler/build/unix release \
      ${lib.optionalString (stdenv.isLinux && !withWayland) "LEGACY=1"}
```
