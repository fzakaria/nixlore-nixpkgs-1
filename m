From: "MROvaiz" <MROvaiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter app build error, Cmake PkgConfig::GTK and graphite2 include missing.
Date: Thu, 12 Sep 2024 16:16:33 +0000
Message-ID: <341147.c2346723564@nixpkgs.nixlore.dev>
In-Reply-To: <341147@nixpkgs.nixlore.dev>
References: <341147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341147#issuecomment-2346723564
X-GitHub-Login: MROvaiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, that may be the same bug I decribed. Try to make a devshell with flutter and `nix develop`ing into it. Maybe that'll work

I have this, and still same error.
```nix
{
  description = "Flutter 3.13.x";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/23.11";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs = {
    self,
    nixpkgs,
    flake-utils,
  }:
    flake-utils.lib.eachDefaultSystem (system: let
      pkgs = import nixpkgs {
        inherit system;
        config = {
          allowUnfree = true;
        };
      };
    in {
      devShell = with pkgs;
        mkShell rec {
          buildInputs = [
            flutter
            jdk17
          ];
        };
    });
}
```
I don't want android development, only linux.
Edit:
I also tried with both example from [nixos-flutter](https://wiki.nixos.org/wiki/Flutter) with android
Both gives Same error, its related to linux.
