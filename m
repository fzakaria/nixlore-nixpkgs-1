From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] autobrr: add package/module/test for autobrr
Date: Fri, 02 Feb 2024 16:09:31 +0000
Message-ID: <283389.rc1476255316@nixpkgs.nixlore.dev>
In-Reply-To: <283389.r1859601841@nixpkgs.nixlore.dev>
References: <283389@nixpkgs.nixlore.dev> <283389.r1859601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283389#discussion_r1476255316
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,106 @@
> [...]
> +        extraGroups = [ "nginx" ];
> +      };
> +    };
> +
> +    users.groups = mkIf (cfg.group == "autobrr") {
> +      autobrr.gid = config.ids.gids.autobrr;
> +    };
> +  };

Does it even _need_ to use actual users? `DynamicUser` on the systemd service should be good enough.

From what I understand, Autobrr does not itself download any files to disk, etc... Which means there's no need to manually create a user for it.
