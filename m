From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 22:13:52 +0000
Message-ID: <409736.rc2122250894@nixpkgs.nixlore.dev>
In-Reply-To: <409736@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2122250894
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -38,14 +40,17 @@ rustPlatform.buildRustPackage rec {
>    RUSTC_BOOTSTRAP = 1;
>    RUSTFLAGS = "--cfg=web_sys_unstable_apis";
>  
> +  OPENSSL_CONF = lib.optionalString stdenv.isDarwin "${openssl.out}/etc/ssl/openssl.cnf";

Please split these changes to its own commit, and add comment on why is this necessary.
