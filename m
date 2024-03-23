From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.9.1 -> 0.10.1, ongoing cross fixes
Date: Sat, 23 Mar 2024 00:41:47 +0000
Message-ID: <297626.rc1536468349@nixpkgs.nixlore.dev>
In-Reply-To: <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
References: <297626@nixpkgs.nixlore.dev> <297626.patch.bbd4b0624689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297626#discussion_r1536468349
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/default.nix b/pkgs/development/misc/resholve/default.nix
> @@ -28,7 +28,7 @@ let
>      stripTests = true;
>      enableOptimizations = false;
>    };
> -  callPackage = lib.callPackageWith (pkgs // { python27 = python27'; });
> +  callPackage = lib.callPackageWith (pkgsBuildHost // { python27 = python27'; });

This seems to be the key change to support cross compilation. Eager to have this well-vetted, though :)

@thiagokokada @k900 Does this smell right to you?
