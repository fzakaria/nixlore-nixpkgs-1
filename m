From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bupstash: init module
Date: Sun, 04 Feb 2024 17:32:41 +0000
Message-ID: <276866.rc1477399564@nixpkgs.nixlore.dev>
In-Reply-To: <276866.rc1476843134@nixpkgs.nixlore.dev>
References: <276866@nixpkgs.nixlore.dev> <276866.rc1476843134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276866#discussion_r1477399564
X-GitHub-Login: mweinelt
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

You can fold that into one specialized function call, that is much more common and well understood by most contributors. I think this is a no-brainer.
