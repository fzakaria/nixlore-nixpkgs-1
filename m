From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sat, 23 Dec 2023 16:07:38 +0000
Message-ID: <276050.c1868322344@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1868322344
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested to update flutter to 3.16.5 using this script and got this error:
```shell
$ python3 update.py 
Flutter version(e.g. 3.13.8): 3.16.5
Engine commit(e.g. 767d8c75e898091b925519803830fc2721658d07): 3f3e560236539b7e2702f5ac790b2a4691b32d49
Dart version(e.g. 3.1.4): 3.2.3
Get artifect hashes? (y/n): y
error:
… <borked>

at «none»:0: (source not available)

… from call site

at «string»:1:6:

1| with import ./. {}; callPackage /tmp/tmp70wfpl69 {}
|      ^

error: function 'anonymous lambda' called without required argument 'callPackage'

at /home/eymeric/tmp/nixpkgs/pkgs/development/compilers/flutter/default.nix:1:1:

1| { callPackage, fetchzip, fetchFromGitHub, dart, lib, stdenv }:
| ^
2| let
{}
error:
… <borked>

at «none»:0: (source not available)

… from call site

at «string»:1:6:

1| with import ./. {}; callPackage /tmp/tmpk7m894mp {}
|      ^

error: function 'anonymous lambda' called without required argument 'callPackage'

at /home/eymeric/tmp/nixpkgs/pkgs/development/compilers/flutter/default.nix:1:1:

1| { callPackage, fetchzip, fetchFromGitHub, dart, lib, stdenv }:
| ^
2| let
Traceback (most recent call last):
  File "/home/eymeric/tmp/nixpkgs/pkgs/development/compilers/flutter/update.py", line 185, in <module>
    main()
  File "/home/eymeric/tmp/nixpkgs/pkgs/development/compilers/flutter/update.py", line 167, in main
    dart_hash = get_dart_hashes(dart_version).strip().replace('\n', '\n  ')
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/eymeric/tmp/nixpkgs/pkgs/development/compilers/flutter/update.py", line 138, in get_dart_hashes
    result_dict[platform] = pattern.findall(stderr)[0]
                            ~~~~~~~~~~~~~~~~~~~~~~~^^^
IndexError: list index out of range
```
