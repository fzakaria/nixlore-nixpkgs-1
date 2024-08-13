From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Tue, 13 Aug 2024 04:07:40 +0000
Message-ID: <334286.c2285301483@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2285301483
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not planning to implemented this `nixfmt` change suggested by the CI:

https://github.com/NixOS/nixpkgs/actions/runs/10363164012/job/28686308371?pr=334286

```
pkgs/development/python-modules/cryptography/40.nix: not formatted
pkgs/development/python-modules/cryptography/vectors-40.nix: not formatted
Ignoring file pkgs/tools/filesystems/ceph/default.nix because it's not formatted in the base commit
Ignoring file pkgs/top-level/python-packages.nix because it's not formatted in the base commit
Some new/changed Nix files are not properly formatted
Please run the following in `nix-shell`:
nixfmt 'pkgs/development/python-modules/cryptography/40.nix' 'pkgs/development/python-modules/cryptography/vectors-40.nix'
Error: Process completed with exit code 1.
```

It's formatting it like this, which looks like the most diff-unfriendly way of doing things, and I'm not planning to take on that maintenance burden that will make backports and other cherry-picks left and right:

```diff
-{ lib
-, stdenv
-, callPackage
-, buildPythonPackage
-, fetchPypi
-, rustPlatform
-, cargo
-, rustc
-, setuptoolsRustBuildHook
-, openssl
-, Security
-, isPyPy
-, cffi
-, pkg-config
-, pytestCheckHook
-, pytest-subtests
-, pythonOlder
-, pretend
-, libiconv
-, libxcrypt
-, iso8601
-, py
-, pytz
-, hypothesis
-}:
+{ lib, stdenv, callPackage, buildPythonPackage, fetchPypi, rustPlatform, cargo
+, rustc, setuptoolsRustBuildHook, openssl, Security, isPyPy, cffi, pkg-config
+, pytestCheckHook, pytest-subtests, pythonOlder, pretend, libiconv, libxcrypt
+, iso8601, py, pytz, hypothesis }:
```

This seems more wrong than makes sense to me -- does `staging-next` have an incorrect version of `nixfmt` somehow?
