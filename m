From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebusd: update to 24.1 and add new log facility option ("device")
Date: Mon, 24 Mar 2025 19:22:54 +0000
Message-ID: <391842.c2749179254@nixpkgs.nixlore.dev>
In-Reply-To: <391842@nixpkgs.nixlore.dev>
References: <391842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391842#issuecomment-2749179254
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sweet - so with that patch (same as the [existing one](https://github.com/NixOS/nixpkgs/blob/91f58b6bb0a235331afd831e10f34e9e9fc542a5/pkgs/by-name/eb/ebusd/patches/ebusd-cmake.patch), this PR just drops the gcc patch), then I think we're ok.

---------

I haven't been able to build ebusd on my nix machine to test it - is this what you execute?
```sh
nix-shell -E '
let
  pkgs = import <nixpkgs> {};
  lib = pkgs.lib;
  stdenv = pkgs.stdenv;


  fetchFromGitHub = pkgs.fetchFromGitHub;
  fetchpatch = pkgs.fetchpatch;
  argparse = pkgs.python3Packages.argparse;
  mosquitto = pkgs.mosquitto;
  cmake = pkgs.cmake;
  autoconf = pkgs.autoconf;
  automake = pkgs.automake;
  libtool = pkgs.libtool;
  pkg-config = pkgs.pkg-config;
  openssl = pkgs.openssl;


  ebusd = import ./ebusd.nix {
    inherit lib stdenv pkgs fetchFromGitHub fetchpatch argparse mosquitto cmake autoconf automake libtool pkg-config openssl;
  };
in
  ebusd
'
```
as I receive an error about argparse (`error: attribute 'argparse' missing`)
