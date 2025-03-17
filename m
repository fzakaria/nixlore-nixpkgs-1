From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: fix browser biometrics
Date: Mon, 17 Mar 2025 18:14:13 +0000
Message-ID: <374068.rc1999368748@nixpkgs.nixlore.dev>
In-Reply-To: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev> <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068#discussion_r1999368748
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -115,6 +115,10 @@ buildNpmPackage rec {
>      pushd apps/desktop/desktop_native/napi
>      npm run build
>      popd
> +
> +    pushd apps/desktop/desktop_native/proxy
> +    cargo build --bin desktop_proxy --release

As far as I can tell there is only one other pkg in nixpkgs that calls `cargo build` directly like this. We probably at least want to take a few things from `cargoBuildHook` if it can’t be used. E.g. `-j`, `--offline`, and perhaps `--target` (though this drv is likely broken for cross-compilation, it would be nice to at least not make it worse).
