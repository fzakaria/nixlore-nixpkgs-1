From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Mon, 05 Feb 2024 19:39:31 +0000
Message-ID: <268133.rc1478800321@nixpkgs.nixlore.dev>
In-Reply-To: <268133.rc1478346156@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.rc1478346156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1478800321
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,185 @@
> [...]
> +      {
> +        assertion = cfg.redis.passwordFile == null || !lib.hasPrefix builtins.storeDir cfg.redis.passwordFile;
> +        message = ''
> +          {option}`services.db-rest.redis.passwordFile` points to
> +          a file in the Nix store. You should use a quoted absolute path to
> +          prevent this.
> +        '';
> +      }

i copied this from somewhere, but adding a special type sounds like a good idea
