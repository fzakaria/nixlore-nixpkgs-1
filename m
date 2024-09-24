From: "jaekong" <jaekong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: swiftly
Date: Tue, 24 Sep 2024 08:13:49 +0000
Message-ID: <326073.c2370577711@nixpkgs.nixlore.dev>
In-Reply-To: <326073@nixpkgs.nixlore.dev>
References: <326073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326073#issuecomment-2370577711
X-GitHub-Login: jaekong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need to use it in the meantime here's a stop-gap solution.
```nix
# flake.nix
{
  description = "Personal package repo.";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
  flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = import nixpkgs { inherit system; };
    in
    {
      packages = pkgs.lib.attrsets.filterAttrs (_: value:
        if value == null then false else true
      ) (builtins.mapAttrs (name: value:
        if value == "directory" then pkgs.callPackage ./pkgs/${name}/package.nix {} else null
      ) (builtins.readDir ./pkgs));
    }
  );
}
```
```nix
# ./pkgs/swiftly/package.nix
{
  lib,
  stdenv,
  makeWrapper
}:
stdenv.mkDerivation rec {
  pname = "swiftly";
  version = "0.4.0";
  src = ./swiftly.tar.gz;
  sourceRoot = ".";
  buildInputs = [ makeWrapper ];
  installPhase = ''
    runHook preInstall
    mkdir -p $out/bin/
    cp swiftly $out/bin/swiftly
    runHook postInstall
  '';
  
  meta = with lib; {
    description = "A Swift toolchain installer and manager, written in Swift.";
    homepage = "https://github.com/swiftlang/swiftly";
    license = licenses.asl20;
    platforms = platforms.darwin;
  };
}
```
I have tried to make a aarch64-darwin binary package of swiftly 0.4.0-dev at my personal package repo, but it still requires you to add below to your `programs.zsh.initExtra` (or some other place where you can set a shell environment.)
```sh
# for macOS
. "/Users/<your user name>/Library/Application Support/swiftly/env.sh"
```
and also, you need to initialize swiftly after you installed it with `swiftly init`.

I reckon if you are using Linux, it wouldn't be too different to make it work the same way. I had to build my `swiftly.tar.gz` from scratch because current release version of swiftly does not support macOS, but it does support Linux and there's a built version available at [swiftly repo](https://github.com/swiftlang/swiftly/releases/tag/0.3.0). You can just tarball it and add it to `./pkgs/swiftly/swiftly.tar.gz`.

It was made just because I personally needed it, and I am not well-versed in packaging, so it's quite messy.

I am planning to move to NUR later, but right now it's not my priority.
