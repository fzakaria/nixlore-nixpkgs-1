From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix eval related to `with lib;` removal
Date: Wed, 04 Sep 2024 15:58:24 +0000
Message-ID: <339356.rc1744055223@nixpkgs.nixlore.dev>
In-Reply-To: <339356.patch.f6306c096199@nixpkgs.nixlore.dev>
References: <339356@nixpkgs.nixlore.dev> <339356.patch.f6306c096199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339356#discussion_r1744055223
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
> @@ -13,7 +13,7 @@
>          };
>          defaultText = lib.literalExpression ''
>            pkgs.glibcLocales.override {
> -            allLocales = any (x: x == "all") config.i18n.supportedLocales;
> +            allLocales = lib.any (x: x == "all") config.i18n.supportedLocales;

real issue
