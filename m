From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 18:45:09 +0000
Message-ID: <317530.rc1643293242@nixpkgs.nixlore.dev>
In-Reply-To: <317530.patch.1cfd74809b83@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.patch.1cfd74809b83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643293242
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,115 @@
> [...]
> +      type = lib.types.int;
> +      description = "Port to bind webserver.";
> +      default = 3000;
> +    };
> +    host = lib.mkOption {
> +      type = lib.types.str;
> +      description = "Host to bind webserver.";
> +      default = "0.0.0.0";

- Can this bind dualtstacked? For example using `::`
- Can we default to localhost, just so people don't accidentally expose this?
