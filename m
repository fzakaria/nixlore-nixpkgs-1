From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Fri, 02 Feb 2024 22:48:50 +0000
Message-ID: <276866.rc1476843869@nixpkgs.nixlore.dev>
In-Reply-To: <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.patch.71cd2b435e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1476843869
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bupstash.nix b/nixos/modules/services/backup/bupstash.nix
> @@ -0,0 +1,666 @@
> [...]
> +    }:
> +    if cfg.repositories.restrictCommands then
> +      builtins.map
> +        (
> +          key:
> +          ''command="${bupstash} serve ${
> +            builtins.toString (builtins.map (a: "--allow-${a}") allowed)
> +          } ${cfg.repositories.home}/${repo}",restrict ${key}''

Since this is within a quoted string, the repository path should be properly escaped
