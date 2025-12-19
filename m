From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 19 Dec 2025 00:04:30 +0000
Message-ID: <423867.rc2633081377@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2633081377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,693 @@
> [...]
> +  '';
> +
> +  sidekiqUnits = lib.attrsets.mapAttrs' (
> +    name: processCfg:
> +    lib.nameValuePair "dawarich-sidekiq-${name}" (
> +      let
> +        jobClassArgs = lib.concatMapStringsSep " " (c: "-q ${c}") processCfg.jobClasses;
> +        jobClassLabel = lib.concatStringsSep "" ([ "" ] ++ processCfg.jobClasses);

```suggestion
        jobClassLabel = lib.concatStringsSep "" processCfg.jobClasses;
```
