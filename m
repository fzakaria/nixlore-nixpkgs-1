From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: fix "mupdf not found" import error
Date: Thu, 15 Aug 2024 09:12:49 +0000
Message-ID: <334596.rc1718169415@nixpkgs.nixlore.dev>
In-Reply-To: <334596.patch.49855636574f@nixpkgs.nixlore.dev>
References: <334596@nixpkgs.nixlore.dev> <334596.patch.49855636574f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334596#discussion_r1718169415
X-GitHub-Login: SuperSandro2000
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

In [`4a3db5a` (#298783)](https://github.com/NixOS/nixpkgs/pull/298783/commits/4a3db5a7999aff6fb1dfcd9c33a5cfb64dd8770e) @dotlambda proposed to move it to buildInputs. What is more correct? I am undecided.
