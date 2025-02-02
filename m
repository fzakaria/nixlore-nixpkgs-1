From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `python2Packages` fail the evaluation due to `dependencies` in the environment.
Date: Sun, 02 Feb 2025 21:42:21 +0000
Message-ID: <340183.c2629568033@nixpkgs.nixlore.dev>
In-Reply-To: <340183@nixpkgs.nixlore.dev>
References: <340183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340183#issuecomment-2629568033
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: no, the breakage is different and not pypy-specific.

Another example is `pypy27Packages.autobahn.optional-dependencies.all`:

```
nix-repl> pypy27Packages.autobahn.optional-dependencies.all
error:
       … while evaluating the attribute 'autobahn.optional-dependencies.all'
         at pkgs/development/python-modules/autobahn/default.nix:86:5:
           85|   optional-dependencies = lib.fix (self: {
           86|     all =
             |     ^
           87|       with self;

       … while evaluating one of the elements to concatenate
         at pkgs/development/python-modules/autobahn/default.nix:88:88:
           87|       with self;
           88|       accelerate ++ compress ++ encryption ++ nvx ++ serialization ++ scram ++ twisted ++ ui;
             |                                                                                        ^
           89|     accelerate = [

       error: expected a list but found a set: { type = "derivation"; LANG = «thunk»; __ignoreNulls = true; __structuredAttrs = false; all = «thunk»; args = «thunk»; buildInputs = «thunk»; builder = «thunk»; cmakeFlags = «thunk»; configureFlags = «thunk»; «48 attributes elided» }
```
