From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/plantuml-server: fix
Date: Wed, 15 Nov 2023 13:51:24 +0000
Message-ID: <267560.r1732077925@nixpkgs.nixlore.dev>
In-Reply-To: <267560@nixpkgs.nixlore.dev>
References: <267560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267560#pullrequestreview-1732077925
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 11.x.nix and 12.x.nix are largely identical, I think it's worth factoring out the common code:

```
# 11.x.nix
{ lib, stdenv, fetchurl }:

import ./common.nix { 
    inherit lib stdenv fetchurl; 
    version = "11.0.18";
    src = ...;
}

```

```
# common.nix

{ lib, stdenv, fetchurl, version, src }:

stdenv.mkDerivation rec {
    inherit version src;
    ...
}

```
