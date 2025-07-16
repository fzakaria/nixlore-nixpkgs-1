From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bookstack: Updated to accommodate passwordless login for mysql & Module now creates themes directory; nixosTests.bookstack: Updated to also test passwordless login for mysql; bookstack: Changed to allow themes directory to be writable
Date: Wed, 16 Jul 2025 06:39:10 +0000
Message-ID: <422309.rc2209408718@nixpkgs.nixlore.dev>
In-Reply-To: <422309.rc2197466411@nixpkgs.nixlore.dev>
References: <422309@nixpkgs.nixlore.dev> <422309.rc2197466411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422309#discussion_r2209408718
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -16,9 +16,13 @@ let
>  
>    artisan = "${cfg.package}/artisan";
>  
> -  env-file-values = lib.attrsets.mapAttrs' (
> -    n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v
> -  ) (lib.attrsets.filterAttrs (n: v: lib.strings.hasSuffix "_FILE" n) cfg.settings);
> +  env-file-values =
> +    lib.attrsets.mapAttrs' (n: v: lib.attrsets.nameValuePair (lib.strings.removeSuffix "_FILE" n) v)

@SuperSandro2000 Just wanted to get your opinion on this change.
