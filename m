From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] komac: format, refactor and add version check hook
Date: Wed, 16 Oct 2024 02:31:00 +0000
Message-ID: <348876.rc1802247809@nixpkgs.nixlore.dev>
In-Reply-To: <348876.rc1802224804@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev> <348876.rc1802224804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876#discussion_r1802247809
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
> @@ -29,34 +32,47 @@ rustPlatform.buildRustPackage {
> [...]
>      OPENSSL_NO_VENDOR = true;
>      YRX_REGENERATE_MODULES_RS = "no";
>      ZSTD_SYS_USE_PKG_CONFIG = true;
>    };
>  
> -  passthru.tests.version = testers.testVersion {
> -    inherit version;
> +  doInstallCheck = true;

It is not ran by default when building rust apps, so we need to enable `doInstallCheck` so `versionCheckHook` can be ran.

with `doInstallCheck = true`
```
test types::short_description::__nutype_ShortDescription__::should_have_valid_default_value ... ok
test types::tag::__nutype_Tag__::should_have_consistent_len_char_boundaries ... ok

test result: ok. 370 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

Finished cargoCheckHook
checkPhase completed in 2 minutes 24 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0
shrinking /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0/bin/komac
checking for references to /build/ in /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0...
patching script interpreter paths in /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0
stripping (with command strip and flags -S -p) in  /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0/bin
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
Executing versionCheckPhase
Did not find version 2.6.0 in the output of the command /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0/bin/komac --help
A manifest creator for winget-pkgs

Usage: komac <COMMAND>

Commands:
  new            Create a new package from scratch
  update         Add a version to a pre-existing package
  remove         Remove a version from winget-pkgs
  cleanup        Finds branches from the fork of winget-pkgs that have had a merged or closed pull request to microsoft/winget-pkgs from them, prompting for which ones to delete [aliases: >
  token          
  list-versions  Lists all versions for a given package [aliases: list]
  show           Output the manifests for a given package and version
  sync-fork      Merges changes from microsoft/winget-pkgs into the fork repository [aliases: sync, merge-upstream]
  complete       Outputs an autocompletion script for the given shell [aliases: autocomplete]
  analyse        Analyses a file and outputs information about it
  help           Print this message or the help of the given subcommand(s)

Options:
  -v, --version  
  -h, --help     Print help
Successfully managed to find version 2.6.0 in the output of the command /nix/store/n0l5i6qwz624yljv645cb6p081lbg33x-komac-2.6.0/bin/komac --version
komac 2.6.0
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
```
without it
```
test types::short_description::__nutype_ShortDescription__::should_have_valid_default_value ... ok
test types::tag::__nutype_Tag__::should_have_consistent_len_char_boundaries ... ok

test result: ok. 370 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

Finished cargoCheckHook
checkPhase completed in 2 minutes 23 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing cargoInstallHook
Finished cargoInstallHook
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/26p6v8j1cpmd80wvhvivkdfg43naf25v-komac-2.6.0
shrinking /nix/store/26p6v8j1cpmd80wvhvivkdfg43naf25v-komac-2.6.0/bin/komac
checking for references to /build/ in /nix/store/26p6v8j1cpmd80wvhvivkdfg43naf25v-komac-2.6.0...
patching script interpreter paths in /nix/store/26p6v8j1cpmd80wvhvivkdfg43naf25v-komac-2.6.0
stripping (with command strip and flags -S -p) in  /nix/store/26p6v8j1cpmd80wvhvivkdfg43naf25v-komac-2.6.0/bin
```
