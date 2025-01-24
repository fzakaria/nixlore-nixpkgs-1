From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 01:55:36 +0000
Message-ID: <365057.rc1927979415@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927979415
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -98,7 +98,8 @@ let
>          ++ lib.optional static "etc";
>        setOutputFlags = false;
>        separateDebugInfo =
> -        !stdenv.hostPlatform.isDarwin && !(stdenv.hostPlatform.useLLVM or false) && stdenv.cc.isGNU;
> +        # Using "cc.isClang" causes infinite recursion.
> +        !stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.cc != "clang" && stdenv.cc.isGNU;

When is `stdenv.hostPlatform.cc == "clang"` but `stdenv.cc.isGNU`? When using `gccStdenv` on LLVM platforms, I guess? But surely that works, if Clang is the problem? But if that was the case then the `useLLVM` check would have been redundant to `stdenv.cc.isGNU` anyway. I don’t know what this is actually guarding against, but I’m pretty sure this is wrong.

Some digging through the commit logs shows that this was added in https://github.com/NixOS/nixpkgs/pull/77780 to fix an infinite recursion error https://github.com/NixOS/nixpkgs/issues/77779 that was caused by https://github.com/NixOS/nixpkgs/commit/00a2084a409e65e9781e9792644bbf5b1b1bca5a. Something is very screwy here. I think that `stdenv.cc.isGNU` should not be causing an infinite recursion here and I really wonder what’s up.

But also, I dunno – does just setting this to `true` work? This was all a long time ago…
