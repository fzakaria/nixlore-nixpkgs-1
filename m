From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mycelium: 0.5.3 -> 0.5.4
Date: Wed, 21 Aug 2024 08:37:52 +0000
Message-ID: <336112.rc1724666327@nixpkgs.nixlore.dev>
In-Reply-To: <336112.rc1723907181@nixpkgs.nixlore.dev>
References: <336112@nixpkgs.nixlore.dev> <336112.rc1723907181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336112#discussion_r1724666327
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
> @@ -38,14 +38,17 @@ rustPlatform.buildRustPackage rec {
>      OPENSSL_DIR = "${lib.getDev openssl}";
>    };
>  
> -  passthru.tests = { inherit (nixosTests) mycelium; };
> +  passthru = {
> +    updateScript = ./update.sh;

Ah right, done, thanks!
