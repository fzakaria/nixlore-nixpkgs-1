From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycparser: fix tests for clang stdenv
Date: Sun, 19 Jan 2025 13:41:48 +0000
Message-ID: <373247.rc1921558210@nixpkgs.nixlore.dev>
In-Reply-To: <373247.rc1921226806@nixpkgs.nixlore.dev>
References: <373247@nixpkgs.nixlore.dev> <373247.rc1921226806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373247#discussion_r1921558210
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

The tests do appear to run on [`x86_64-darwin`](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.pycparser.x86_64-darwin) and [`aarch64-darwin`](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.pycparser.aarch64-darwin). We can prevent unnecessary rebuilds by adding `!stdenv.hostPlatform.isDarwin`.
