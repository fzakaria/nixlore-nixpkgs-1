From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sun, 01 Dec 2024 05:02:00 +0000
Message-ID: <357229.rc1864736773@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864736773
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users.${cfg.user} = mkDefaultAttrs {
> +      isSystemUser = true;
> +      group = config.services.nginx.group;
> +      home = cfg.dataDir;
> +      createHome = true;
> +    };

We can probably just use the standard priority for these definitions. There isn't much reason to be messing with this user's group and home when that may break things, so it'd be better block behind `lib.mkForce`, etc anyways
