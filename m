From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: Build desktop proxy
Date: Sat, 09 Aug 2025 16:37:34 +0000
Message-ID: <425477.rc2264849068@nixpkgs.nixlore.dev>
In-Reply-To: <425477.rc2244199577@nixpkgs.nixlore.dev>
References: <425477@nixpkgs.nixlore.dev> <425477.rc2244199577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425477#discussion_r2264849068
X-GitHub-Login: SuperSandro2000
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

Those are the same flags as the hook is calling https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/hooks/cargo-build-hook.sh#L41

I think the only reason to use the rust platform tools is to properly do cross.
