From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Fri, 19 Jul 2024 18:31:48 +0000
Message-ID: <328472.rc1684811625@nixpkgs.nixlore.dev>
In-Reply-To: <328472.patch.ecc9dd9e55e2@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.patch.ecc9dd9e55e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1684811625
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
> @@ -309,12 +298,12 @@ in {
>      services.snipe-it.config = {
>        APP_ENV = "production";
>        APP_KEY._secret = cfg.appKeyFile;
> +      APP_KEY.prefix = "base64:";

I guess it's a small breaking change that `base64:` is alway added. The module used to only add it if it wasn't there.
