From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 21 Sep 2025 01:12:54 +0000
Message-ID: <398587.rc2365888911@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347249559@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347249559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365888911
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
> @@ -118,8 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
>      # almost cross-compiles, however fails with
>      # ** (process:9234): WARNING **: Failed to load shared library '/nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0' referenced by the typelib: /nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0: cannot open shared object file: No such file or directory
>      "-Ddocs=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
> -    # We don't use firewalld in NixOS
> -    "-Dfirewalld_zone=false"

Hey there, my PC is an `x86_64-linux` machine and this PR did in fact cause some rebuilds for my configuration. I just let it build for a few hours on max jobs set to 4 and it went mostly smoothly.

Seeing your comment for the `x86_64-linux`, I remember one package stalling in its test suite. I don't remember which package it was, but I think I just tried exiting and restarting the build for that package a few times. I know the tests were related to HTTP requests, but I think it was probably due to some tests being flaky.
