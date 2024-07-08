From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init module
Date: Mon, 08 Jul 2024 05:37:17 +0000
Message-ID: <323743.rc1668017341@nixpkgs.nixlore.dev>
In-Reply-To: <323743.rc1667982051@nixpkgs.nixlore.dev>
References: <323743@nixpkgs.nixlore.dev> <323743.rc1667982051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323743#discussion_r1668017341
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

I thought about doing that, but I really wanted to keep `host` and `port` out of the `glance` configuration file. IMO, it seems better doing so, but perhaps I am totally wrong.
The `recursiveUpdate` is needed to let those top level options (`host` and `port`) to take precedence over `settings`.
