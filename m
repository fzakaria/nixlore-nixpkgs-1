From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: multiplex builder always provides attributes
Date: Sun, 11 May 2025 16:39:51 +0000
Message-ID: <406207.rc2083569087@nixpkgs.nixlore.dev>
In-Reply-To: <406207.patch.19d4f53b72f8@nixpkgs.nixlore.dev>
References: <406207@nixpkgs.nixlore.dev> <406207.patch.19d4f53b72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406207#discussion_r2083569087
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

https://github.com/NixOS/nixpkgs/pull/368366/files#diff-3f6a5eea0b39457aafc25a8802186e0685957214bce4cc2455d6f66e0d2822cbR83-R84
