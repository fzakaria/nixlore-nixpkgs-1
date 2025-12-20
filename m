From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sat, 20 Dec 2025 18:31:49 +0000
Message-ID: <423867.rc2637265209@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2633081377@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2633081377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2637265209
X-GitHub-Login: diogotcorreia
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

Leftover from mastodon... They probably meant for the separator to be `" "` instead, but I've changed it to be a bit prettier anyway
