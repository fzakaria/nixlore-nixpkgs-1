From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 17:01:20 +0000
Message-ID: <357830.rc1852529350@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852368328@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852368328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852529350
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

Because if the `dataDir` is `/var/lib/omnom`, the ["StateDirectory" and "StateDirectoryMode"](https://github.com/NixOS/nixpkgs/pull/357830/commits/0a5c1db64bdd10073cc56bcab8a2522cb84e78d9#diff-bea2407e6c4faab93ae203e0d057587a28fcb3dd03e2f5b288b7709d7286b15aR134-R135) systemd options can be used, instead.

Do you think it'd be better to handle it all using tmpfiles?
