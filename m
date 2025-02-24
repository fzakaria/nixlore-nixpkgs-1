From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher-unwrapped: add patch to make MangoHud 0.8 work correctly
Date: Mon, 24 Feb 2025 18:56:39 +0000
Message-ID: <384791.rc1968242217@nixpkgs.nixlore.dev>
In-Reply-To: <384791.patch.c1efe2557219@nixpkgs.nixlore.dev>
References: <384791@nixpkgs.nixlore.dev> <384791.patch.c1efe2557219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384791#discussion_r1968242217
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
> @@ -87,6 +84,13 @@ stdenv.mkDerivation (finalAttrs: {
>        (lib.cmakeFeature "CMAKE_INSTALL_PREFIX" "${placeholder "out"}/Applications/")
>      ];
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/PrismLauncher/PrismLauncher/commit/3295b0717a8c4805022eccb74fee2304361d8dab.patch";
> +      hash = "sha256-A7DrmI00dFUNZLoMFDfym7e5rSFg6V4/MjVxAnQwT6E=";
> +    })

Consider adding a short comment that explains why this is needed
