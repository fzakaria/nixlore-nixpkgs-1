From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.accelerate: overrideCabal from GH
Date: Fri, 25 Apr 2025 08:26:56 +0000
Message-ID: <401552.rc2059796209@nixpkgs.nixlore.dev>
In-Reply-To: <401552.rc2059776377@nixpkgs.nixlore.dev>
References: <401552@nixpkgs.nixlore.dev> <401552.rc2059776377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401552#discussion_r2059796209
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -20,6 +20,30 @@ with haskellLib;
> [...]
> +      (addBuildDepends [
> +        self.double-conversion
> +        self.formatting
> +        self.microlens
> +      ])
> +
> +      (overrideCabal (drv: {
> +        version = "unstable-1.3.0.0";

I think only the variant with the version number up front is actually correct, i.e. `1.3.0.0-unstable-2025-04-25`. That's because [`builtins.parseDrvName`](https://nix.dev/manual/nix/2.18/language/builtins#builtins-parseDrvName) (and possibly other places, dunno) depends on the version starting with a digit.

(If there is no version number, it should be a starting 0, so `0-unstable-...`)
