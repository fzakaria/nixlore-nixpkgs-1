From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypdf2: fix
Date: Sun, 26 May 2024 10:41:30 +0000
Message-ID: <314743.rc1615155479@nixpkgs.nixlore.dev>
In-Reply-To: <314743.patch.c23eeb99931d@nixpkgs.nixlore.dev>
References: <314743@nixpkgs.nixlore.dev> <314743.patch.c23eeb99931d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314743#discussion_r1615155479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdf2/default.nix b/pkgs/development/python-modules/pypdf2/default.nix
> @@ -22,9 +21,10 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ flit-core ];
>  
> -  propagatedBuildInputs = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
> +  dependencies = lib.optionals (pythonOlder "3.10") [ typing-extensions ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
> +  # no test

There are tests https://github.com/py-pdf/pypdf/tree/main/tests

We probably need to fetch from GitHub to get them
