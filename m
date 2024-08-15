From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Thu, 15 Aug 2024 10:32:24 +0000
Message-ID: <334596.rc1718240598@nixpkgs.nixlore.dev>
In-Reply-To: <334596.rc1718169415@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev> <334596.rc1718169415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#discussion_r1718240598
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
> @@ -76,7 +77,7 @@ buildPythonPackage rec {
>      gumbo
>    ] ++ lib.optionals (stdenv.system == "x86_64-darwin") [ memstreamHook ];
>  
> -  propagatedBuildInputs = [ mupdf-cxx ];
> +  propagatedBuildInputs = [ (toPythonModule mupdf-cxx) ];

Are buildInputs even included in the environment when using pythonWithPackages envs? Mupdf itself provides a python module, so it needs to be part of the env, and I don't see how moving this to buildInputs changes that?
