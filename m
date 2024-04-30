From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srcOnly: could not find a non-empty variable whose name to assign to outputMan with `gtk2` derivation
Date: Tue, 30 Apr 2024 17:02:00 +0000
Message-ID: <308050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308050
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm trying to get the sources of the `lxappearance` and `gkt2` packages using flake,
for debugging. For `lxappearance` it worked out - in the `result/src` directory I can
see the sources,

tree -AL 1 result/src/lxappearance-0.6.3-source/
```
result/src/lxappearance-0.6.3-source/
├── acinclude.m4
├── aclocal.m4
├── AUTHORS
├── ChangeLog
├── compile
├── config.h.in
├── configure
├── configure.ac
├── COPYING
├── data
├── depcomp
├── install-sh
├── Makefile.am
├── Makefile.in
├── man
├── missing
├── NEWS
├── po
├── README
├── src
└── TODO

5 directories, 17 files

```
but the `gtk2` build fails with an error.

`nix build` result:
```
error: builder for '/nix/store/qwv8rh6bwm8i8dlbj6syzyz3k82cilyd-gtk+-2.24.33-source.drv' failed with exit code 1;
       last 6 log lines:
       >
       > error: _assignFirst: could not find a non-empty variable whose name to assign to outputMan.
       >        The following variables were all unset or empty:
       >            man dev
       > /nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 692: pop_var_context: head of shell_variables not a function context
       > /nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 699: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/qwv8rh6bwm8i8dlbj6syzyz3k82cilyd-gtk+-2.24.33-source.drv'.
error: 1 dependencies of derivation '/nix/store/n6kc705vnjcransqsziqigj3ssgpqyi8-my-packages.drv' failed to build
```
### Steps To Reproduce

1. Create directory with this `flake.nix`

   flake.nix```nix
   {
     description = "Testing environment for lxappearance with gtk2";
   
     inputs = {
       nixpkgs .url = "github:nixos/nixpkgs/nixos-unstable";
     };
   
     outputs = { self, nixpkgs }:
       let
         system = "x86_64-linux";
         pkgs = nixpkgs.legacyPackages."${system}".extend (final: prev: {
           gtk2 = prev.gtk2.overrideAttrs (final: prev: {
             separateDebugInfo = true;
           });
         });
   
         lxappearanceWithDebug = pkgs.enableDebugging (pkgs.lxappearance-gtk2.overrideAttrs (final: prev: {
           dontStrip = true;
           configureFlags = prev.configureFlags ++ [ "--enable-debug" ];
         }));
   
         gdb = pkgs.gdb.override (final: {
           enableDebuginfod = true;
         });
   
         # Function to create source packages
         mkSrcDerivation = pkg:
           let
             srcPkg = pkgs.srcOnly pkg;
           in srcPkg.overrideAttrs
             ({ name, ... }: {
               installPhase = ''
                   mkdir -p "$out/src/${name}"
                   cp -r . "$out/src/${name}"
               '';
             });
       in {
         packages."${system}".default =
           with pkgs; buildEnv {
             name = "my-packages";
             paths = with pkgs; [
               # test lxappearance
               lxappearanceWithDebug
               gdb
               nixseparatedebuginfod
               gtk2.debug
   
               # Source packages
               (mkSrcDerivation lxappearanceWithDebug)
               (mkSrcDerivation gtk2)
             ];
           };
       };
   }
   ```
   With `flake.lock`

   flake.lock```
   {
     "nodes": {
       "nixpkgs": {
         "locked": {
           "lastModified": 1714253743,
           "narHash": "sha256-mdTQw2XlariysyScCv2tTE45QSU9v/ezLcHJ22f0Nxc=",
           "owner": "nixos",
           "repo": "nixpkgs",
           "rev": "58a1abdbae3217ca6b702f03d3b35125d88a2994",
           "type": "github"
         },
         "original": {
           "owner": "nixos",
           "ref": "nixos-unstable",
           "repo": "nixpkgs",
           "type": "github"
         }
       },
       "root": {
         "inputs": {
           "nixpkgs": "nixpkgs"
         }
       }
     },
     "root": "root",
     "version": 7
   }
   ```
2. Run `nix build`

### Expected behavior

Directory `result/` directory contains `src/gtk2-source/`, in which you can find the patched `gtk2` sources.

### Notify maintainers

@sternenseemann

### Metadata

See Steps To Reproduce section.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308050
