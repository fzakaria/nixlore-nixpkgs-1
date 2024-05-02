From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] psysh: 0.11.21 -> 0.12.3 + build-support/php: update
Date: Thu, 02 May 2024 20:52:28 +0000
Message-ID: <308608.rc1588341790@nixpkgs.nixlore.dev>
In-Reply-To: <308608.patch.47bfa0e5ece3@nixpkgs.nixlore.dev>
References: <308608@nixpkgs.nixlore.dev> <308608.patch.47bfa0e5ece3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308608#discussion_r1588341790
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/psysh/default.nix b/pkgs/development/php-packages/psysh/default.nix
> @@ -1,18 +1,33 @@
> [...]
> +    hash = "sha256-v2UAhxnfnVwA05sxcqMU5vmQcwlBcc901PYJqYf+pCw=";
>    };
>  
> -  composerLock = ./composer.lock;
> -  vendorHash = "sha256-FZFeO7UiVssxTf0JX6wdjrAE+jucYnfQJA1eOng39lQ=";
> +  composerLock = fetchurl {
> +    name = "composer.lock";
> +    url = "https://github.com/bobthecow/psysh/releases/download/v${finalAttrs.version}/composer-v0.12.3.lock";

```suggestion
    url = "https://github.com/bobthecow/psysh/releases/download/v${finalAttrs.version}/composer-v${finalAttrs.version}.lock";
```
