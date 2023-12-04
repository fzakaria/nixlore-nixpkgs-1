From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Mon, 04 Dec 2023 21:30:25 +0000
Message-ID: <269469.rc1414524957@nixpkgs.nixlore.dev>
In-Reply-To: <269469.rc1413178350@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev> <269469.rc1413178350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#discussion_r1414524957
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -211,6 +242,10 @@ in
>          assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
>          message = "a password cannot be specified if services.zammad.database.createLocally is set to true";
>        }
> +      {
> +        assertion = cfg.redis.createLocally -> cfg.redis.host == "localhost";
> +        message = "the redis host must be localhost if services.zammad.redis.createLocally is set to true";
> +      }

Because Zammad wants to use TCP for redis by default, and the module just adopts this.
