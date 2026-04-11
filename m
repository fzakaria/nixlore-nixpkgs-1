From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 11 Apr 2026 14:53:40 +0000
Message-ID: <424464.rc3068175681@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.68e6fb9603ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3068175681
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2820,6 +2820,8 @@ with pkgs;
>  
>    nanoemoji = with python3Packages; toPythonApplication nanoemoji;
>  
> +  navidromePlugins = recurseIntoAttrs (callPackage ../by-name/na/navidrome/plugins { });

Use `makeExtensible` to allow overrides and `packagesFromDirectoryRecursive` to enable auto-calling.
