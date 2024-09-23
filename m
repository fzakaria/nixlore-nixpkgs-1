From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password unable to build
Date: Mon, 23 Sep 2024 17:52:21 +0000
Message-ID: <341801.c2368977730@nixpkgs.nixlore.dev>
In-Reply-To: <341801@nixpkgs.nixlore.dev>
References: <341801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341801#issuecomment-2368977730
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, just need the nixpkgs rev from the lock file.

However, I'm still unable to reproduce, this builds on nixos-unstable and a commit from a 1st Sept, so I'm still missing something:
```nix
nix build -I nixpkgs=flake:nixpkgs/nixos-unstable --impure --expr '
with import <nixpkgs> {};
pkgsStatic.callPackage <nixpkgs/nixos/modules/security/wrappers/wrapper.nix> {
  sourceProg = "${pkgs.hello}/bin/hello";
  debug = true;
  unsecvars = lib.overrideDerivation (pkgs.srcOnly pkgs.glibc) ({ name, ... }: { name = "${name}-unsecvars"; installPhase = "mkdir $out; cp sysdeps/generic/unsecvars.h $out"; });
}'
```
