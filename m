From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 17:08:43 +0000
Message-ID: <357830.rc1852545266@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852373322@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852373322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852545266
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +    # If the service user is not dynamic, a normal group must exist
> +    users.groups = lib.mkIf ((!isDynamicUser) && (cfg.group == "omnom")) { omnom = { }; };
> +
> +    systemd.tmpfiles.rules = lib.mkIf (cfg.dataDir != "/var/lib/omnom") (
> +      [
> +        "d ${cfg.dataDir}                       0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static                0750 ${cfg.user} ${cfg.group} - -"
> +        "d ${cfg.dataDir}/static/data           0750 ${cfg.user} ${cfg.group} - -"

What happens if `cfg.settings.storage.root` is different than `cfg.dataDir`, though? Should we assert that they're not both set? which I guess can also be done for the `cfg.settings.app.debug` and  `cfg.debug` options.
