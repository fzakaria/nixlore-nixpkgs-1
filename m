From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendDerivation: Add derivation attribute
Date: Tue, 16 Jan 2024 13:56:58 +0000
Message-ID: <281161.rc1453463945@nixpkgs.nixlore.dev>
In-Reply-To: <281161.rc1452783857@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev> <281161.rc1452783857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161#discussion_r1453463945
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -264,6 +266,24 @@ rec {
> [...]
> +      #   dependencies, all the way up to the bootstrap binaries.
> +      # drvPath was traditionally a DrvDeep dependency, which makes it unsuitable
> +      # for many use cases, including usage from a well-behaved Nix CLI.
> +      # - `nix build foo.drvPath` _should_ mean: realise all those 25+ GB!
> +      # - `nix build foo.derivation` does not realise anything, because it only
> +      #   needs to instantiate a normal `.drv` closure, and that already constitutes
> +      #   a valid store path.
> +      derivation = assert condition; drv.derivation or (builtins.unsafeDiscardOutputDependency drv.drvPath);

> confusing.

Maybe it's because we are late to define _package attribute set_, which should take the place of some of the usage of _derivation_.

Good thing the Nix team decided to go ahead with [a definition of package attribute set](https://github.com/NixOS/nix/pull/9762/files) yesterday. It may take some time for that to seep through, until we have RFC 92 (dynamic derivations) or multi-derivation packages as a forcing function.
