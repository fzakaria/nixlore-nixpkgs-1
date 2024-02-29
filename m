From: "ahkohd" <ahkohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: 2.0-1272 -> 2.0-1368
Date: Thu, 29 Feb 2024 07:17:49 +0000
Message-ID: <292253.c1970546061@nixpkgs.nixlore.dev>
In-Reply-To: <292253@nixpkgs.nixlore.dev>
References: <292253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292253#issuecomment-1970546061
X-GitHub-Login: ahkohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested it locally by using this overlay, and it works.

```nix
{ config, pkgs, lib, ... }:

{
  nixpkgs.overlays = [
    (self: super: {
      # https://github.com/NixOS/nixpkgs/pull/292253
      roon-server = (import (builtins.fetchTarball {
        url =
          "https://github.com/NixOS/nixpkgs/archive/aaab0c5c0c074d8f90ebe94827839d11e446eea9.tar.gz";
        sha256 = "1a440d07vwy310jx77j9jsk2m7hlg2vdycg0hnahz6fv8mx5mvdl";
      }) {
        localSystem = "x86_64-linux";
        config = { allowUnfree = true; };
      }).roon-server;
    })
  ];
}
```
