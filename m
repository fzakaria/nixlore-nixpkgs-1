From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Fri, 22 Nov 2024 20:12:45 +0000
Message-ID: <357830.rc1854596889@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852368328@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852368328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1854596889
X-GitHub-Login: eljamm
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

They indeed do. Creating the `settings.storage.root` is enough so I removed them.
