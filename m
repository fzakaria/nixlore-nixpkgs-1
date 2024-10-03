From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:09:58 +0000
Message-ID: <346043.rc1786789118@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786056414@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786056414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786789118
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -20,6 +20,18 @@ let
> [...]
> +
> +  mkBootstrapStdenv =
> +    stdenv:
> +    stdenv.override (old: {
> +      extraBuildInputs = map (
> +        pkg:
> +        if lib.isDerivation pkg && lib.getName pkg == "apple-sdk" then
> +          pkg.override { enableBootstrap = true; }

`extraBuildInputs` can contain things other than the SDK, so I’m trying to preserve those while doing the replacement. How else would I detect the SDK to swap it with a bootstrap version?

The reason for having a `bootstrapStdenv` is because it’s needed to build packages that are propagated by the SDK. If the SDK that propagates them were used to build them, it would cause an infinite recursion.

Note that this isn’t done via overrides in the stdenv bootstrap because that doesn’t work for cross-compilation.
