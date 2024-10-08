From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Tue, 08 Oct 2024 10:55:15 +0000
Message-ID: <342372.rc1791655456@nixpkgs.nixlore.dev>
In-Reply-To: <342372.rc1791653970@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.rc1791653970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1791655456
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -44,14 +44,16 @@ let
> [...]
> -    in {
> -      warnings = flatten (mapAttrsToList oneBondWarnings cfg.bonds);
> -    };
> +  bondWarnings = {
> +    warnings.networking.bonds.deprecatedOptions = lib.mapAttrs (bondName: bond:
> +      lib.mergeAttrsList (map (optName: {
> +        ${optName} = {
> +          condition = (cfg.bonds.${bondName}.${optName} or null) != null;

Actually after 7 years it's probably time to remove these legacy options and not waste any more time on them.
