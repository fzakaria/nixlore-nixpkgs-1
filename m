From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 05 Jan 2025 12:29:14 +0000
Message-ID: <369283.rc1903261071@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1903194316@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1903194316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1903261071
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15553,6 +15553,12 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  buildTypstPackage = callPackage ../build-support/build-typst-package.nix {};
> +
> +  typstPackages = callPackage ./typst-packages.nix {
> +    callPackage = lib.callPackageWith (pkgs // { inherit buildTypstPackage; });
> +  };

> Then I suppose we don't need it?

It's up to you to decide how you want this to work. To be honest, I still don't understand everything in your PR so, I let you do some progress and then I'll test it out.

FYI: You can see an example of external use of `packagesFromDirectoryRecursive` in https://github.com/drupol/pkgs-by-name-for-flake-parts/
