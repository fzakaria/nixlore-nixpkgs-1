From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 17:27:58 +0000
Message-ID: <406207.rc2083578821@nixpkgs.nixlore.dev>
In-Reply-To: <406207.rc2083569087@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.rc2083569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083578821
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -77,8 +92,15 @@ let
> [...]
> +            # Only keep the existing package if it is newer than the one we are considering or it is supported on the
> +            # current platform and the one we are considering is not.
> +            if
> +              existingPackage != null
> +              && (
> +                packageOlder package existingPackage
> +                || (!packageSupportedPlatform package && packageSupportedPlatform existingPackage)
> +              )

Added a comment to reference it when calling `lib.sort`.
