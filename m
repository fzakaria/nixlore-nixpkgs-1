From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-{gc,optimise}: do not start when switching
Date: Mon, 30 Jun 2025 13:02:22 +0000
Message-ID: <415324.rc2175023050@nixpkgs.nixlore.dev>
In-Reply-To: <415324.patch.e9efb4240e3c@nixpkgs.nixlore.dev>
References: <415324@nixpkgs.nixlore.dev> <415324.patch.e9efb4240e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415324#discussion_r2175023050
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

```suggestion
```
