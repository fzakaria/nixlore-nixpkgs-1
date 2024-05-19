From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] build-support/php: init new builder `php.buildComposerWithPlugin`, refactor `php.packages.composer`, etc
Date: Sun, 19 May 2024 12:59:35 +0000
Message-ID: <312231.rc1606027819@nixpkgs.nixlore.dev>
In-Reply-To: <312231.patch.d503bc4f4a20@nixpkgs.nixlore.dev>
References: <312231@nixpkgs.nixlore.dev> <312231.patch.d503bc4f4a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312231#discussion_r1606027819
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/composer-local-repo-plugin/default.nix b/pkgs/development/php-packages/composer-local-repo-plugin/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    owner = "nix-community";
> +    repo = "composer-local-repo-plugin";
> +    rev = version;
> +    hash = "sha256-edbn07r/Uc1g0qOuVBZBs6N1bMN5kIfA1b4FCufdw5M=";
> +  };
> +
> +  composerLock = ./composer.lock;
> +  vendorHash = "sha256-SL3HiYTVaUwcEfnRO932MWgOP1VRkxTl3lxLbW0qiTY=";

This seems to be exposed as a package, because it is in `top-level/php-packages.nix`. Shouldn't it therefore have meta attrs?
