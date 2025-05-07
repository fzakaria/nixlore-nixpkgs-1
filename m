From: "ivalery111" <ivalery111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Wed, 07 May 2025 17:40:08 +0000
Message-ID: <403862.rc2078157602@nixpkgs.nixlore.dev>
In-Reply-To: <403862.rc2076988425@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.rc2076988425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2078157602
X-GitHub-Login: ivalery111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pkgs,
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  cmake,
> +  withStatic ? true,
> +  withShared ? true,

> ```nix
>   withStatic ? stdenv.hostPlatform.isStatic,
>   withShared ? !withStatic,
> ```
> 
> `stdenv.hostPlatform.isStatic` is false by default, so `withShared` becomes true, which leads to the tests being run. 😉

Oh, sorry for unnecessary noise. This changes were lost during "fixing history" process :) Fixed.
