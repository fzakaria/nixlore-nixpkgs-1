From: "iFreilicht" <iFreilicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Mon, 15 Apr 2024 13:04:51 +0000
Message-ID: <299680.c2056807523@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2056807523
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your bisect is pretty wide, unfortunately. Seems like 1266 commits counting with `--oneline` and `wc -l`.

A more comprehensive serach:

```
$ git diff --stat=999 725315ad7f88c8c09c2ce57ae5d7ccb6e910fc40..db0a71076b55bd8c326190eacd63eb7810205597 | grep darwin | grep -v os-specific | grep -v tools                                                                                    ✔ 
 doc/{packages => builders/special}/darwin-builder.section.md                                              |   16 +--
 pkgs/applications/audio/feishin/darwin.nix                                                                |    2 +-
 pkgs/applications/version-management/guilt/darwin-fix.patch                                               |   20 ---
 pkgs/development/compilers/fpc/binary-builder-darwin.sh                                                   |    2 +-
 pkgs/development/compilers/gcc/patches/11/libgcc-aarch64-darwin-detection.patch                           |   21 ---
 pkgs/development/compilers/gcc/patches/4.9/darwin-clang-as.patch                                          |   16 ---
 pkgs/development/compilers/gcc/patches/8/gcc8-darwin-as-gstabs.patch                                      |   96 -------------
 pkgs/development/compilers/gcc/patches/9/gcc9-darwin-as-gstabs.patch                                      |   99 --------------
 pkgs/development/libraries/aalib/darwin.patch                                                             |    6 +-
 pkgs/development/python-modules/cffi/darwin-use-libffi-closures.diff                                      |   11 +-
 pkgs/stdenv/darwin/default.nix                                                                            |   58 ++++++--
 pkgs/top-level/darwin-packages.nix                                                                        |   10 +-
 ```
 
 I think the reason for this issue might be that zig actually fails to build, so as @sheldonneuberger-sc says, the packages have to be rebuilt locally (which of course fails).
 
 So the underlying issue might actually be https://github.com/NixOS/nixpkgs/issues/290512
