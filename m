From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 04 Feb 2024 16:00:48 +0000
Message-ID: <276866.rc1477349119@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476843134@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476843134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1477349119
X-GitHub-Login: Tom-Hubrecht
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

https://nixos.org/manual/nix/stable/language/builtins.html#builtins-toString says that the elements are joined by spaces
