From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 18:52:49 +0000
Message-ID: <394621.rc2596517215@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596478453@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596478453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596517215
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,245 @@
> [...]
> +      default = false;
> +      description = "Configure nginx as a reverse proxy for Spliit.";
> +    };
> +
> +    host = mkOption {
> +      type = lib.types.str;
> +      description = "Domain on which nginx will serve Spliit";
> +    };

I'm personally a fan of having the reverse proxy config in the module.
Makes it super easy if you are using nginx and even if you are not using nginx you get a config you can adapt to what every reverse proxy you are using.

But I don't know what direction nixpkgs want to head with such options so I'm also fine with removing it.
