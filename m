From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-{gc,optimise}: make `dates` parameter more consistent
Date: Tue, 07 Jan 2025 15:32:17 +0000
Message-ID: <371483.rc1905634463@nixpkgs.nixlore.dev>
In-Reply-To: <371483.patch.66af7af1fcc0@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev> <371483.patch.66af7af1fcc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483#discussion_r1905634463
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
> @@ -86,7 +86,7 @@ in
>        description = "Nix Garbage Collector";
>        script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
>        serviceConfig.Type = "oneshot";
> -      startAt = lib.optional cfg.automatic cfg.dates;
> +      startAt = lib.optionals cfg.automatic cfg.dates;

I don't think we want a potentially nested list here
