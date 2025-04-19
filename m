From: "dianqk" <dianqk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rustup: refactor
Date: Sat, 19 Apr 2025 10:56:25 +0000
Message-ID: <400028.rc2051452856@nixpkgs.nixlore.dev>
In-Reply-To: <400028.rc2051445851@nixpkgs.nixlore.dev>
References: <400028@nixpkgs.nixlore.dev> <400028.rc2051445851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400028#discussion_r2051452856
X-GitHub-Login: dianqk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -128,7 +140,7 @@ rustPlatform.buildRustPackage rec {
>      chmod +x $out/nix-support/ld-wrapper.sh
>    '';
>  
> -  env = lib.optionalAttrs (pname == "rustup") {
> +  env = lib.optionalAttrs (finalAttrs.pname == "rustup") {

Oops, I totally don't remember why I wrote it.
