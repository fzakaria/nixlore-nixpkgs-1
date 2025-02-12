From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Wed, 12 Feb 2025 01:39:56 +0000
Message-ID: <378966.rc1951856866@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1938640922@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1938640922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1951856866
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,71 @@
> [...]
> +    };
> +    matrixUser = mkOption {
> +      type = types.str;
> +      description = "Matrix user to use for the bot.";
> +    };
> +    matrixRooms = mkOption {
> +      type = types.str;
> +      description = "Matrix rooms the bot will join.";

Why can't this be an array? Couldn't we declare this as an array of strings (ideally enforcing that the room names don't contain `|`), and then join those strings with `|` when we need the env var? (That feels like an appropriate level of abstraction for a structured nix module option, and will enable things like modular configuration for users.)
