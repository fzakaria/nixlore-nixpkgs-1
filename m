From: "jzacsh" <jzacsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: breakpad: src/common/module.cc:194:52: error: 'find_if' is not a member of 'std'
Date: Tue, 31 Dec 2024 20:55:25 +0000
Message-ID: <368994.c2566707095@nixpkgs.nixlore.dev>
In-Reply-To: <368994@nixpkgs.nixlore.dev>
References: <368994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368994#issuecomment-2566707095
X-GitHub-Login: jzacsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems to have been caused by a stdenv version change. `prev.breakpad.override { stdenv = pkgs.gcc13Stdenv; };` builds fine.

Could someone explain how to place that fix into a standard /etc/configuration.nix for nixos? From https://nixos.wiki/wiki/Overlays#In_NixOS I'm guessing that's an has this:

```
{ config, pkgs, lib, ... }:
{
   # [...]
   nixpkgs.overlays = [ (final: prev: /* overlay goes here */) ];
}
```

But I don't quite understand nix lang well enough to combine the two (have tried various things like `nixpkgs.overlays = [ (final: prev: {prev.breakpad.override { stdenv = pkgs.gcc13Stdenv; }}) ];`)
