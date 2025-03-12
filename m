From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Wed, 12 Mar 2025 19:46:42 +0000
Message-ID: <384838.rc1992191419@nixpkgs.nixlore.dev>
In-Reply-To: <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.patch.1161ba59a7be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1992191419
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -57,28 +77,88 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      -name "libtest_ffi${stdenv.hostPlatform.extensions.sharedLibrary}" -o \
> +      -name "libtest_napi${stdenv.hostPlatform.extensions.sharedLibrary}" \
> +      -delete
>    '';
>  
>    postInstall = lib.optionalString canExecute ''
> +    rm $out/bin/denort
> +    rm $out/bin/test_server

This needs to live outside of `canExecute` please or cross-platform builds will end up with additional binaries.

---

Also this method is opt-out of extra bits, but do we want to be opt-in instead? It'd just mean we wouldn't accidentally package more testing utils etc without noticing. This part isn't a big blocker.
