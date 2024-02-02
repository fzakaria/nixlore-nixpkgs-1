From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 22:48:10 +0000
Message-ID: <276866.rc1476843134@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476843134
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +      allowed,
> +    }:
> +    if cfg.repositories.restrictCommands then
> +      builtins.map
> +        (
> +          key:
> +          ''command="${bupstash} serve ${
> +            builtins.toString (builtins.map (a: "--allow-${a}") allowed)

I don't know if `toString` makes any semantics guarantees. Please use `concatMapStringsSep " "` instead. Furthermore, please avoid using any `builtins` directly, and prefer their `lib` counterpart.
