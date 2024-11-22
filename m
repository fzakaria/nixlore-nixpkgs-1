From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 10:59:34 +0000
Message-ID: <357830.rc1853735322@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852368328@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852368328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1853735322
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +
> +    systemd.tmpfiles.rules = lib.mkIf (cfg.dataDir != "/var/lib/omnom") (
> +      [
> +        "d ${cfg.dataDir}                       0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static                0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static/data           0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static/data/resources 0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static/data/snapshots 0750 ${cfg.user} ${cfg.group} - -"

That's true but does that application create the `/static/static/data/resources`, `/static/data/snapshots` folders itself or do we need to create them?
