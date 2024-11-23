From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use a shell script for native `emulator`
Date: Sat, 23 Nov 2024 11:45:57 +0000
Message-ID: <357309.c2495451744@nixpkgs.nixlore.dev>
In-Reply-To: <357309@nixpkgs.nixlore.dev>
References: <357309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357309#issuecomment-2495451744
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 4c81eb765194611cc142b392a53b2f4cf58445e7 "lib/systems: use a shell script for native `emulator`" broke the eval of `mesonEmulatorHook.crossFile` attribute in `staging` as:

```
$ nix eval --impure --expr 'with import ./. {}; mesonEmulatorHook.crossFile'
error:
       … while evaluating the attribute 'crossFile'
         at pkgs/top-level/all-packages.nix:2570:11:
         2569|         substitutions = {
         2570|           crossFile = writeText "cross-file.conf" ''
             |           ^
         2571|               [binaries]

       … in the condition of the assert statement
         at pkgs/build-support/trivial-builders/default.nix:132:5:
          131|     # TODO: To fully deprecate, replace the assertion with `lib.isString` and remove the warning
          132|     assert lib.assertMsg (lib.strings.isConvertibleWithToString text) ''
             |     ^
          133|       pkgs.writeText ${lib.strings.escapeNixString name}: The second argument should be a string, but it's a ${builtins.typeOf text} instead.'';

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a string but found a set: { type = "derivation"; __ignoreNulls = true; __structuredAttrs = «thunk»; all = «thunk»; allowSubstitutes = false; args = «thunk»; buildCommand = «thunk»; buildInputs = «thunk»; builder = «thunk»; checkPhase = «thunk»; «39 attributes elided» }
```
