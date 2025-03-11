From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: avoid running dotnet fetch-deps script twice
Date: Tue, 11 Mar 2025 14:41:30 +0000
Message-ID: <388989.c2714586376@nixpkgs.nixlore.dev>
In-Reply-To: <388989@nixpkgs.nixlore.dev>
References: <388989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388989#issuecomment-2714586376
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood avalonia update script is still broken, same on master:

update log
```console
nixpkgs ❯ nix-shell maintainers/scripts/update.nix --argstr package avalonia                                                   

Going to be running update for following packages:
 - Avalonia-11.0.11

Press Enter key to continue...

Running update for:
Enqueuing group of 1 packages
 - Avalonia-11.0.11: UPDATING ...
 - Avalonia-11.0.11: ERROR

--- SHOWING ERROR LOG FOR Avalonia-11.0.11 ----------------------

warning: unknown experimental feature 'repl-flake'
this path will be fetched (0.04 MiB download, 0.25 MiB unpacked):
  /nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0
copying path '/nix/store/zdq6akd9g725irwkgdihsd7pyzi0mdk1-nix-update-1.9.0' from 'https://cache.nixos.org'...
warning: unknown experimental feature 'repl-flake'
warning: unknown experimental feature 'repl-flake'
warning: unknown experimental feature 'repl-flake'
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/src/Avalonia.DesignerSupport/Remote/HtmlTransport/webapp/package-lock.json
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/tests/Avalonia.DesignerSupport.Tests/Remote/HtmlTransport/webapp/package-lock.json
prefetch-npm-deps /nix/store/dc85x9rv9bzkz70w7mjwqbpk1a55257x-source/src/Browser/Avalonia.Browser/webapp/package-lock.json
warning: unknown experimental feature 'repl-flake'
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'Avalonia-11.2.5-fetch-deps'
         whose name attribute is located at /home/gep/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:375:7

       … while evaluating attribute 'text' of derivation 'Avalonia-11.2.5-fetch-deps'
         at /home/gep/nixpkgs/pkgs/build-support/trivial-builders/default.nix:106:17:
          105|       ({
          106|         inherit text executable checkPhase allowSubstitutes preferLocalBuild;
             |                 ^
          107|         passAsFile = [ "text" ]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘dotnet-sdk-7.0.120’ in /home/gep/nixpkgs/pkgs/development/compilers/dotnet/build-dotnet.nix:222 is marked as insecure, refusing to evaluate.


       Known issues:
        - Dotnet SDK 7.0.120 is EOL, please use 8.0 (LTS) or 9.0 (Current)

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘dotnet-sdk-7.0.120’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "dotnet-sdk-7.0.120"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘dotnet-sdk-7.0.120’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "dotnet-sdk-7.0.120"
              ];
            }
/home/gep/nixpkgs/pkgs/by-name/av/avalonia/update.bash: line 27: : command not found


--- SHOWING ERROR LOG FOR Avalonia-11.0.11 ----------------------
The update script for Avalonia-11.0.11 failed with exit code 127
```
