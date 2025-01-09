From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix building on i686-linux
Date: Thu, 09 Jan 2025 13:26:43 +0000
Message-ID: <372178.rc1908798012@nixpkgs.nixlore.dev>
In-Reply-To: <372178.rc1908211656@nixpkgs.nixlore.dev>
References: <372178@nixpkgs.nixlore.dev> <372178.rc1908211656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372178#discussion_r1908798012
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
> @@ -17,6 +17,9 @@
>  }:
>  
>  with python3Packages;
> +let
> +  i686Linux = python3Packages.stdenv.buildPlatform.system == "i686-linux";

I removed the `python3Packages.` prefix. This is still the same thing as `python3Packages.stdenv` because of the `with python3Packages;` which I didn’t notice before. Is that what you wanted, or should I add `stdenv` to the list of function parameters at the top of the file?
