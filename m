From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-multiversion: fix build
Date: Sat, 23 Nov 2024 15:50:32 +0000
Message-ID: <358468.rc1855215949@nixpkgs.nixlore.dev>
In-Reply-To: <358468.rc1855212456@nixpkgs.nixlore.dev>
References: <358468@nixpkgs.nixlore.dev> <358468.rc1855212456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358468#discussion_r1855215949
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-multiversion/default.nix b/pkgs/development/python-modules/sphinx-multiversion/default.nix
> @@ -24,6 +24,8 @@ buildPythonPackage rec {
>    dependencies = [ sphinx ];
>    nativeCheckInputs = [ unittestCheckHook ];
>  
> +  doCheck = false; # because of "NO TESTS RAN" error

I think the imports check is controlled by `dontUsePythonImportsCheck` instead.
