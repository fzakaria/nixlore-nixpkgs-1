From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 22:39:22 +0000
Message-ID: <409736.rc2122282182@nixpkgs.nixlore.dev>
In-Reply-To: <409736@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2122282182
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -38,14 +40,18 @@ rustPlatform.buildRustPackage rec {
>    RUSTC_BOOTSTRAP = 1;
>    RUSTFLAGS = "--cfg=web_sys_unstable_apis";
>  
> +  # Fix for Tailwindcss v3 to use SSL on darwin during cargo leptos build
> +  OPENSSL_CONF = lib.optionalString stdenv.isDarwin "${openssl.out}/etc/ssl/openssl.cnf";

I still find this very strange, since it shouldn't be using openssl at all on macos, instead the Security framework. cc @wegank for ideas.
