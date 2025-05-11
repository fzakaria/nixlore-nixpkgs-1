From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 16:42:35 +0000
Message-ID: <406207.rc2083569773@nixpkgs.nixlore.dev>
In-Reply-To: <406207.rc2083569087@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.rc2083569087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083569773
X-GitHub-Login: SomeoneSerge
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

Unfortunately, though, we won't be able to see trofi's commit message in git-blame https://github.com/NixOS/nixpkgs/pull/368366/commits/9fd753ea84e5035b357a275324e7fd7ccfb1fc77
