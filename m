From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flarum: init at 1.8.1, module
Date: Sun, 02 Jun 2024 14:41:20 +0000
Message-ID: <311608.rc1623457473@nixpkgs.nixlore.dev>
In-Reply-To: <311608.patch.7ad171b5add5@nixpkgs.nixlore.dev>
References: <311608@nixpkgs.nixlore.dev> <311608.patch.7ad171b5add5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311608#discussion_r1623457473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,210 @@
> [...]
> +        Type = "oneshot";
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +      path = [config.services.phpfpm.phpPackage];
> +      script = ''
> +        mkdir -p ${cfg.stateDir}/{extensions,public/assets/avatars}
> +        mkdir -p ${cfg.stateDir}/storage/{cache,formatter,sessions,views}

This should use tmpfiles.d. A few months back was a treewide PR which converted many of those occurrences
