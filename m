From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init module
Date: Mon, 08 Jul 2024 06:39:27 +0000
Message-ID: <323743.rc1668071716@nixpkgs.nixlore.dev>
In-Reply-To: <323743.rc1667982051@nixpkgs.nixlore.dev>
References: <323743@nixpkgs.nixlore.dev> <323743.rc1667982051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323743#discussion_r1668071716
X-GitHub-Login: drupol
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

OK cool.

This PR introduce a new service. That service has a configuration file and is bound to an address and a port.

For transparency, I definitely think that those 2 network settings should be clearly separated from the config file.

When thinking twice about your proposal, it actually could be a good idea because `port` and `host` are still separated... but I'm having trouble seeing how to make it work since those settings needs to be wrapped under `server.port` and `server.host` in the `glance` config file.

Have you tried your proposal, is it working?
