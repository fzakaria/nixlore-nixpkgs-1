From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: fix and clean up multiplex builder package selection logic
Date: Sun, 11 May 2025 16:39:15 +0000
Message-ID: <405707.rc2083568988@nixpkgs.nixlore.dev>
In-Reply-To: <405707.patch.030575ecb20d@nixpkgs.nixlore.dev>
References: <405707@nixpkgs.nixlore.dev> <405707.patch.030575ecb20d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405707#discussion_r2083568988
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/multiplex.nix b/pkgs/development/cuda-modules/generic-builders/multiplex.nix
> @@ -50,49 +41,55 @@ let
> [...]
> +          existingPackage = newestPackages.${majorMinorVersion} or null;
> +        in
> +        newestPackages
> +        // {
> +          ${majorMinorVersion} =
> +            # Only keep the existing package if it is newer than the one we are considering.
> +            if existingPackage != null && lib.versionOlder package.version existingPackage.version then
> +              existingPackage

https://github.com/NixOS/nixpkgs/pull/368366/files#diff-3f6a5eea0b39457aafc25a8802186e0685957214bce4cc2455d6f66e0d2822cbR83-R84
