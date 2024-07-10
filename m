From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] materialx: move to python3Packages
Date: Wed, 10 Jul 2024 06:45:15 +0000
Message-ID: <326041.c2219687168@nixpkgs.nixlore.dev>
In-Reply-To: <326041@nixpkgs.nixlore.dev>
References: <326041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326041#issuecomment-2219687168
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like we have to move materialx to python3Packages to fix this?
```
$ nix-build -A python311.pkgs.openusd
...
-- Found Boost: /nix/store/w4dfa1akyciynv6i9l0963fr386wbayk-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found version "1.81.0")
-- Disabling boost-provided cmake config
-- Found Python3: /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3.12 (found version "3.12.4") found components: Interpreter Development Development.Module Development.Embed
CMake Error at /nix/store/ll2b6cslly4v30im7qk34f9y21ziiz1i-cmake-3.29.6/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Boost (missing: python312) (found version "1.81.0")
```
Does materialx have a Python API?
