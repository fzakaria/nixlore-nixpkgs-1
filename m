From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 08:28:26 +0000
Message-ID: <324127.rc1692699638@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692699638
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,283 @@
> [...]
> +        default = "immich";
> +        description = "The server name of the immich redis instance.";
> +      };
> +      port = mkOption {
> +        type = types.port;
> +        default = 6379;
> +        description = "The port that redis will listen on.";
> +      };

These options are a bit confusing. What's the difference between the `host` and `serverName`? Why would there be a port to listen on?

As a user, I'd expect to declare a  `host` and `port` here for the redis server that immich is supposed to use. I'd expect them to default to `localhost` and `services.redis.port` respectively but you'd be able to set them to an external server if you'd like.
