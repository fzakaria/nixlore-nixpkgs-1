From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: add support for experimental jit compilation
Date: Sat, 15 Mar 2025 16:16:44 +0000
Message-ID: <348786.rc1997026495@nixpkgs.nixlore.dev>
In-Reply-To: <348786.rc1896645011@nixpkgs.nixlore.dev>
References: <348786@nixpkgs.nixlore.dev> <348786.rc1896645011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348786#discussion_r1997026495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -161,6 +167,9 @@ let
>      pythonOnBuildForHost
>    ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [
>      stdenv.cc.cc.libllvm.out

I don't think we want to support this if it pins a specific llvm version. We have 19 on master for both darwin and linux in the meantime.
