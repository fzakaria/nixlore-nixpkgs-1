From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 31 Oct 2025 14:49:29 +0000
Message-ID: <423867.rc2481679556@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2375588036@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2375588036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2481679556
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +
> +  sidekiqUnits = lib.attrsets.mapAttrs' (
> +    name: processCfg:
> +    lib.nameValuePair "dawarich-sidekiq-${name}" (
> +      let
> +        jobClassArgs = toString (builtins.map (c: "-q ${c}") processCfg.jobClasses);
> +        jobClassLabel = toString ([ "" ] ++ processCfg.jobClasses);
> +        threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);

whoops, read through this too fast i guess.
