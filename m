From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:36:01 +0000
Message-ID: <374132.rc1917301608@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917301608
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,100 @@
> [...]
> +              port
> +              str
> +            ])
> +          );
> +        options = {
> +          DISCORD_CLIENT_ID = mkOption {
> +            type = types.nullOr types.int;
> +            default = null;

Can the server still function without any of these set?

If not, it would probably be a good idea to make sure these *can't* be nullable and require the user to set them -- else you end up with errors at runtime after only setting `services.vencloud.enable = true`
