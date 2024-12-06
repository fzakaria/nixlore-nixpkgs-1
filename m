From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Fri, 06 Dec 2024 09:44:24 +0000
Message-ID: <334596.rc1872945917@nixpkgs.nixlore.dev>
In-Reply-To: <334596.rc1718169415@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev> <334596.rc1718169415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#discussion_r1872945917
X-GitHub-Login: FliegendeWurst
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

Yes, `dependencies` would be best. However it is currently roughly equivalent to `propagatedBuildInputs` anyway.
