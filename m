From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: Build desktop proxy
Date: Thu, 31 Jul 2025 02:14:37 +0000
Message-ID: <425477.rc2244199577@nixpkgs.nixlore.dev>
In-Reply-To: <425477.patch.875383a0e559@nixpkgs.nixlore.dev>
References: <425477@nixpkgs.nixlore.dev> <425477.patch.875383a0e559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425477#discussion_r2244199577
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -132,6 +136,10 @@ buildNpmPackage' rec {
>      pushd apps/desktop/desktop_native/napi
>      npm run build
>      popd
> +
> +    pushd apps/desktop/desktop_native/proxy
> +    cargo build --bin desktop_proxy --release -j $NIX_BUILD_CORES --offline

I’m somewhat wary of calling `cargo build` directly like this seeing as no other package in nixpkgs appears to do it.

Since the desktop proxy is so small, it seems reasonable to make it a separate derivation—we could probably reuse the cargodeps etc. Probably doesn’t need to be a separate pkg, just drv.
