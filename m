From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Sat, 27 Jul 2024 00:43:25 +0000
Message-ID: <326623.rc1693710500@nixpkgs.nixlore.dev>
In-Reply-To: <326623.rc1693662908@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev> <326623.rc1693662908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#discussion_r1693710500
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/openvpn3.nix b/nixos/modules/programs/openvpn3.nix
> @@ -1,43 +1,116 @@
> [...]
> -        enableSystemdResolved = config.services.resolved.enable;
> +in {
> +  options.programs.openvpn3 = let
> +    inherit (lib)
> +      mkEnableOption mkPackageOption mkOption literalExpression max options
> +      lists;
> +    inherit (lib.types) bool submodule ints;
> +  in {

(see note below about imports' scope)
