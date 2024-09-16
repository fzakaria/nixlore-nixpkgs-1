From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Mon, 16 Sep 2024 18:56:32 +0000
Message-ID: <342372.rc1761696070@nixpkgs.nixlore.dev>
In-Reply-To: <342372.patch.ea8d27f4d1ac@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev> <342372.patch.ea8d27f4d1ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#discussion_r1761696070
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -44,14 +44,16 @@ let
> [...]
> +  bondWarnings = {
> +    warnings.networking.bonds.deprecatedOptions = lib.mapAttrs (bondName: bond:
> +      lib.mergeAttrsList (map (optName: {
> +        ${optName} = {
> +          condition = (cfg.bonds.${bondName}.${optName} or null) != null;
> +          message = "${bondName}.${optName} is deprecated, use ${bondName}.driverOptions";
> +        };
> +      }) bondDeprecation.deprecated)

Would like to have https://github.com/NixOS/nixpkgs/pull/270127 here as well
