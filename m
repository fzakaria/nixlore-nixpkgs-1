From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbcsr: fix libxsmm discovery
Date: Thu, 29 Aug 2024 20:45:17 +0000
Message-ID: <337940.rc1737160365@nixpkgs.nixlore.dev>
In-Reply-To: <337940.patch.d8ba445570a7@nixpkgs.nixlore.dev>
References: <337940@nixpkgs.nixlore.dev> <337940.patch.d8ba445570a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337940#discussion_r1737160365
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxsmm/default.nix b/pkgs/development/libraries/libxsmm/default.nix
> @@ -35,10 +35,23 @@ stdenv.mkDerivation rec {
> [...]
>  
> +    # Set rpath for all binaries and shared libraries explicitly.
> +    # Otherwise the rpath contains /build/source/lib paths
> +    for F in $out/bin/* $out/lib/*.so*; do
> +      patchelf --set-rpath ${rpath} $F
> +    done
> +
>      moveToOutput "share/libxsmm" "$doc"

```suggestion
    moveToOutput "share/libxsmm" '${!outputDoc}"
```
(is the proper method, as I recently learned myself)
