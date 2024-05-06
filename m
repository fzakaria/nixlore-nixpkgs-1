From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: reorganize files
Date: Mon, 06 May 2024 17:20:32 +0000
Message-ID: <309605.rc1591326538@nixpkgs.nixlore.dev>
In-Reply-To: <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
References: <309605@nixpkgs.nixlore.dev> <309605.patch.3d155494e45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309605#discussion_r1591326538
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -46,15 +46,15 @@
>  , fetchpatch
>  }:
>  
> +let
> +  builders = callPackages ../build-support/php/builders { };

`callPackage`, on the other hand, should import a file that contains a function that returns a single derivation. There is no such function for function returning attribute set of attribute sets of derivations.
