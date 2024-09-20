From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 20 Sep 2024 07:35:27 +0000
Message-ID: <343184.rc1768130199@nixpkgs.nixlore.dev>
In-Reply-To: <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.patch.af4720c14d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1768130199
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  buildFeatures = [ "all" ];
> +
> +  doCheck = false;
> +
> +  OPENSSL_NO_VENDOR = 1;
> +  OPENSSL_DIR = "${openssl.dev}";
> +  OPENSSL_LIB_DIR = "${openssl.out}/lib";
> +  RUSTFLAGS = "-C target-cpu=native";

These three should not be needed, and the third is breaking cross compilation. Try removing them.
