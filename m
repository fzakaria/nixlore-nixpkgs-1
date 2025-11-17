From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 17 Nov 2025 19:41:10 +0000
Message-ID: <423867.rc2535311915@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2535311915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,729 @@
> [...]
> +    exec ${lib.getExe dawarichRails} console "$@"
> +  '';
> +
> +  sidekiqUnits = lib.attrsets.mapAttrs' (
> +    name: processCfg:
> +    lib.nameValuePair "dawarich-sidekiq-${name}" (
> +      let
> +        jobClassArgs = toString (builtins.map (c: "-q ${c}") processCfg.jobClasses);

stringifieing a map is not nice, lets rather use a lib.concat helper
