From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Sun, 09 Jun 2024 18:35:37 +0000
Message-ID: <309156.rc1632367621@nixpkgs.nixlore.dev>
In-Reply-To: <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.patch.cd6a977aee83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632367621
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,313 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    users.users.alist = lib.optionalAttrs (cfg.user == "alist") {
> +      description = "Alist user";
> +      isSystemUser = true;
> +      group = cfg.group;
> +    };
> +    users.groups.alist = lib.optionalAttrs (cfg.group == "alist") { };

Is creating a user mandatory? Can't we use a systemd dynamic user?
