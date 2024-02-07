From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Wed, 07 Feb 2024 16:42:27 +0000
Message-ID: <285177.rc1481781105@nixpkgs.nixlore.dev>
In-Reply-To: <285177.patch.54e0dba1d2ac@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.patch.54e0dba1d2ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1481781105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33067,7 +33067,9 @@ with pkgs;
>  
>    krane = callPackage ../applications/networking/cluster/krane { };
>  
> -  krita = libsForQt5.callPackage ../applications/graphics/krita { };
> +  krita = libsForQt5.callPackage ../applications/graphics/krita/wrapper.nix { };
> +
> +  krita-unwrapped = libsForQt5.callPackage ../applications/graphics/krita { };

This should probably be moved to passhtru.unwrapped of the wrapper
