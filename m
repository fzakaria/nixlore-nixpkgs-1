From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Sun, 01 Sep 2024 12:02:47 +0000
Message-ID: <338334.rc1740090134@nixpkgs.nixlore.dev>
In-Reply-To: <338334.rc1739992700@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev> <338334.rc1739992700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#discussion_r1740090134
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14204,7 +14204,9 @@ self: super: with self; {
>  
>    scikit-tda = callPackage ../development/python-modules/scikit-tda { };
>  
> -  scipy = callPackage ../development/python-modules/scipy { };
> +  scipy = callPackage ../development/python-modules/scipy {
> +    numpy = numpy_2;

Use `numpy` everywhere. And propagate it.
