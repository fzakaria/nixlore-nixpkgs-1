From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Mon, 05 Aug 2024 16:48:29 +0000
Message-ID: <331823.rc1704392489@nixpkgs.nixlore.dev>
In-Reply-To: <331823.patch.7257425b0c50@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.patch.7257425b0c50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1704392489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,324 @@
> [...]
> +      default = {
> +        "pm" = "dynamic";
> +        "pm.max_children" = 32;
> +        "pm.start_servers" = 2;
> +        "pm.min_spare_servers" = 2;
> +        "pm.max_spare_servers" = 4;
> +        "pm.max_requests" = 500;
> +      };

This should be moved to config and defaultText otherwise setting one value overwrites all of these.
