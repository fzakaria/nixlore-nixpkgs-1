From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Tue, 24 Dec 2024 10:45:53 +0000
Message-ID: <348786.rc1896645011@nixpkgs.nixlore.dev>
In-Reply-To: <348786.patch.ca75b89e6dca@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev> <348786.patch.ca75b89e6dca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#discussion_r1896645011
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -161,6 +167,9 @@ let
>      pythonOnBuildForHost
>    ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [
>      stdenv.cc.cc.libllvm.out

To adapt for darwin system, this should be modified because it overrides `llvm` at the last of `nativeBuildInputs`. Python 3.13.1 tries to find `llvm-readobj-18` and `libllvm.out` defaults to 16, which is not acceptable.

A possible solution is adding a condition `&& (!jitSupport)`, but this is a little ugly.
