From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Sun, 20 Oct 2024 11:27:46 +0000
Message-ID: <333670.c2424864341@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2424864341
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 58bfe741230877e32be930a581bd2f89980b40d5 `buildPython*: Deprecate and remove (buildPython* { ... }).override` broke `python3Packages.pythonCatchConflictsHook.tests.catches-conflict-multiple-chains` eval on `master` as:

```
$ nix-instantiate -A python3Packages.pythonCatchConflictsHook.tests.catches-conflict-multiple-chains
error: attribute 'overrideDerivation' missing
       at /tmp/z/nixpkgs/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook-tests.nix:41:36:
           40|   # in order to test for a failing build, wrap it in a shell script
           41|   expectFailure = build: errorMsg: build.overrideDerivation (old: {
             |                                    ^
           42|     builder = writeShellScript "test-for-failure" ''
```
