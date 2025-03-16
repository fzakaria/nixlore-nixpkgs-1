From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 16 Mar 2025 20:56:40 +0000
Message-ID: <369283.rc1997706964@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1997705235@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1997705235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1997706964
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -60,7 +61,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    versionCheckProgramArg = [ "--version" ];
>    doInstallCheck = true;
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    typstPackages = callPackage ./typst-packages.nix { };

Good idea.
