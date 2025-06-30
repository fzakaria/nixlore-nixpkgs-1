From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-{gc,optimise}: do not start when switching
Date: Mon, 30 Jun 2025 12:56:15 +0000
Message-ID: <415324.rc2175011112@nixpkgs.nixlore.dev>
In-Reply-To: <415324.patch.e9efb4240e3c@nixpkgs.nixlore.dev>
References: <415324@nixpkgs.nixlore.dev> <415324.patch.e9efb4240e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415324#discussion_r2175011112
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -88,6 +88,9 @@ in
>        script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
>        serviceConfig.Type = "oneshot";
>        startAt = lib.optionals cfg.automatic cfg.dates;
> +      # do not start and delay when switching
> +      restartIfChanged = false;
> +      stopIfChanged = false;

It should be enough to just set `restartIfChanged = false;` here.

https://github.com/NixOS/nixpkgs/blob/d50f788f4dfa7fbebfa65b2ae4b26fe228291c8f/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs#L597-L602
