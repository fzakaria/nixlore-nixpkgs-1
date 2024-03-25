From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.radio-beam: Fix build
Date: Mon, 25 Mar 2024 00:53:33 +0000
Message-ID: <298610.rc1536956372@nixpkgs.nixlore.dev>
In-Reply-To: <298610.patch.e487bc2ae19b@nixpkgs.nixlore.dev>
References: <298610@nixpkgs.nixlore.dev> <298610.patch.e487bc2ae19b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298610#discussion_r1536956372
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radio-beam/default.nix b/pkgs/development/python-modules/radio-beam/default.nix
> @@ -21,6 +21,10 @@ buildPythonPackage rec {
>      hash = "sha256-7AFkuuYLzibwwgz6zrFw0fBXCnGLzdm4OgT+Chve5jU=";
>    };
>  
> +  # Fix distutils deprecation in Python 3.12. See:
> +  # https://github.com/radio-astro-tools/radio-beam/pull/124
> +  patches = [ ./fix-distutil-depr.patch ];

Why not use `fetchpatch2`?
