From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Thu, 15 Aug 2024 10:33:21 +0000
Message-ID: <334596.rc1718241376@nixpkgs.nixlore.dev>
In-Reply-To: <334596.rc1718169415@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev> <334596.rc1718169415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#discussion_r1718241376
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

But I am not 100% familiar with the python nix packaging. From the documentation, I think the most correct would be to put it in "dependencies"?
