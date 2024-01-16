From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.extendDerivation: Add derivation attribute
Date: Tue, 16 Jan 2024 13:28:31 +0000
Message-ID: <281161.rc1453428637@nixpkgs.nixlore.dev>
In-Reply-To: <281161.rc1452783857@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev> <281161.rc1452783857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161#discussion_r1453428637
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

What would it be confused with?

I think you might be onto something though, because there could be more information about the derivation that we might want to put here. E.g. `{ path = "/nix/store/....drv"; drvAttrs = { ... }; inputDrvs = /* not available yet */; inputSrc = /* same problem */; }`.

Also I feel tempted to change `path` to `outPath`, which would be convenient, but also very wrong because there's nothing "out" about a `.drv`.
`derivation.drvPath` would be too confusing, with `drvPath` being this weird legacy thing.
