From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Fri, 03 Jan 2025 23:03:46 +0000
Message-ID: <370661.rc1902226342@nixpkgs.nixlore.dev>
In-Reply-To: <370661.patch.2b969610d645@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev> <370661.patch.2b969610d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#discussion_r1902226342
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
> @@ -62,8 +62,7 @@ buildPythonPackage rec {
>      hash = "sha256-slBJleeDi0mCVThty4NUX4M9vaCLV+E8rnp1Ab77TmE=";
>    };
>  
> -  stdenv =
> -    if python.stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else python.stdenv;
> +  stdenv = python.stdenv;

BTW, I think these are no‐ops (probably should have caught them during review).
