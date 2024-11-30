From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 06:07:02 +0000
Message-ID: <357229.rc1864102124@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864102124
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,157 @@
> [...]
> +        "listen.owner" = "nginx";
> +        "catch_workers_output" = true;
> +        "pm.max_children" = "32";
> +        "pm.start_servers" = "2";
> +        "pm.min_spare_servers" = "2";
> +        "pm.max_spare_servers" = "4";
> +        "pm.max_requests" = "500";
> +      };

It might be better to use `mkMerge` on the option itself with these defaults, similar to what we do with the NGINX virtual host
