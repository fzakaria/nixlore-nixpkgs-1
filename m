From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pysmartdl: fix tests
Date: Mon, 05 May 2025 23:35:13 +0000
Message-ID: <404507.rc2074372654@nixpkgs.nixlore.dev>
In-Reply-To: <404507.patch.565a8722a179@nixpkgs.nixlore.dev>
References: <404507@nixpkgs.nixlore.dev> <404507.patch.565a8722a179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404507#discussion_r2074372654
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmartdl/default.nix b/pkgs/development/python-modules/pysmartdl/default.nix
> @@ -22,6 +22,11 @@ buildPythonPackage rec {
>  
>    nativeCheckInputs = [ pytestCheckHook ];
>  
> +  # https://docs.python.org/3/whatsnew/3.13.html#unittest
> +  preCheck = ''
> +    substituteInPlace test/test_pySmartDL.py \

Upstream is nearly dead so I guess it's fine if we don't send it there...
