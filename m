From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sat, 08 Feb 2025 08:00:19 +0000
Message-ID: <373247.rc1947533704@nixpkgs.nixlore.dev>
In-Reply-To: <373247.rc1921226806@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev> <373247.rc1921226806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247#discussion_r1947533704
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>    nativeCheckInputs = [ unittestCheckHook ];
>    disabled = pythonOlder "3.8";
>  
> +  preCheck = lib.optionalString stdenv.cc.isClang ''

How exactly does it diverge? I don't see how it causes a divergence. Also, don't we have many conditionals aside from LLVM stuff which causes divergences?
