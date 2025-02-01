From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cffi: disable checks for `pkgsLLVM` build
Date: Sat, 01 Feb 2025 12:36:17 +0000
Message-ID: <373301.rc1938268262@nixpkgs.nixlore.dev>
In-Reply-To: <373301.rc1938125536@nixpkgs.nixlore.dev>
References: <373301@nixpkgs.nixlore.dev> <373301.rc1938125536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373301#discussion_r1938268262
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -49,7 +49,7 @@ else
>      # The tests use -Werror but with python3.6 clang detects some unreachable code.
>      env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-unused-command-line-argument -Wno-unreachable-code -Wno-c++11-narrowing";
>  
> -    doCheck = !stdenv.hostPlatform.isMusl;
> +    doCheck = !(stdenv.hostPlatform.isMusl || stdenv.hostPlatform.useLLVM or false);

`buildPythonPackage` uses `doCheck` for what actually becomes the `installCheck` phase.
