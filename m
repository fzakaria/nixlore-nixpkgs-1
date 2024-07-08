From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init module
Date: Mon, 08 Jul 2024 06:03:27 +0000
Message-ID: <323743.rc1668037270@nixpkgs.nixlore.dev>
In-Reply-To: <323743.rc1667982051@nixpkgs.nixlore.dev>
References: <323743@nixpkgs.nixlore.dev> <323743.rc1667982051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323743#discussion_r1668037270
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -0,0 +1,135 @@
> [...]
> +    port = lib.mkOption {
> +      description = "Glance port to listen on";
> +      default = 8080;
> +      type = types.port;
> +    };
> +
> +    settings = mkOption {
> +      type = settingsFormat.type;

By all means :) I guess I should also clarify that this is a completely non-blocking suggestion.

But I'm interested to hear your thoughts. What are the merits of keeping these outside `settings`? Is it better for discoverability, or for similarity with other modules?

The only downside I can see is a scenario where someone has an existing configuration and rewrites it to nix, only to put everything in settings and be surprised that the `host` and `port` is overwritten by the `default` values on the other options. I guess it's unlikely, since most people probably use https://search.nixos.org or something similar to discover options, but I know I have been bitten by similar overwriting mechanisms before.
