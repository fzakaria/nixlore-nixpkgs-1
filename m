From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sat, 18 Jan 2025 21:57:45 +0000
Message-ID: <373247.rc1921227304@nixpkgs.nixlore.dev>
In-Reply-To: <373247.patch.f337efba641f@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev> <373247.patch.f337efba641f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247#discussion_r1921227304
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
> +    substituteInPlace examples/using_gcc_E_libc.py \
> +      --replace-fail "'gcc'" "'clang'"

Maybe `${stdenv.cc.targetPrefix}cc` is better so cross works?
