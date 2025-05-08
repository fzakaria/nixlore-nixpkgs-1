From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: name and consolidate use of fixups pattern
Date: Thu, 08 May 2025 13:31:36 +0000
Message-ID: <404973.rc2079727192@nixpkgs.nixlore.dev>
In-Reply-To: <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
References: <404973@nixpkgs.nixlore.dev> <404973.patch.ab39a0fffaaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404973#discussion_r2079727192
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -321,7 +329,26 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
>    };
> -})
> +})).overrideAttrs
> +  (
> +    # Perform package-specific fixup, if it exists.
> +    # NOTE: If we do not apply the fixup function here, the `override` attribute added by `callPackage` could return a
> +    # version of this derivation without the fixup having been applied.
> +    if maybeFixup != null then callPackage maybeFixup { } else { }

could unwrap `maybeFixup` earlier in the let-in
