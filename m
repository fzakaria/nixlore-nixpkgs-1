From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sun, 19 Jan 2025 11:53:14 +0000
Message-ID: <373247.rc1921536362@nixpkgs.nixlore.dev>
In-Reply-To: <373247.rc1921226806@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev> <373247.rc1921226806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247#discussion_r1921536362
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
> @@ -22,6 +23,10 @@ buildPythonPackage rec {
>    nativeCheckInputs = [ unittestCheckHook ];
>    disabled = pythonOlder "3.8";
>  
> +  preCheck = lib.optionalString stdenv.cc.isClang ''

Do we though?  Trying to call `gcc` when we know we're on a clang stdenv seems to be the wrong thing to do in all cases.
