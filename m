From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Thu, 28 Mar 2024 22:28:03 +0000
Message-ID: <287609.rc1543795066@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1543140795@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1543140795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1543795066
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,417 @@
> [...]
> +    let
> +      dependencies = topologicallyOrderedPropagatedDependencies input;
> +    in
> +    lib.foldr (
> +      pkg: newPackages:
> +      let
> +        replacement = replacePropagatedPackages newPackages pkg.package;
> +        outPath = builtins.unsafeDiscardStringContext pkg.key;

Yeah, that’s redundant. I’ll drop it.
