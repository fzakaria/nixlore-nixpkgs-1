From: "zorrobert" <zorrobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot --flake .` fails due to build error for `git-2.42.0`
Date: Sat, 30 Mar 2024 14:14:26 +0000
Message-ID: <300212.c2028083575@nixpkgs.nixlore.dev>
In-Reply-To: <300212@nixpkgs.nixlore.dev>
References: <300212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300212#issuecomment-2028083575
X-GitHub-Login: zorrobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem but I'm not sure if they are related. I'm running unstable with home-manager and no flakes. When I try to rebuild my system, it fails for git-2.43.2:

```
[...]
make: 'cmd-list.made' is up to date.
    * new asciidoc flags
    GEN howto-index.txt
    ASCIIDOC git-tools.html
    ASCIIDOC git-bisect-lk2009.html
[...]
    ASCIIDOC git.xml
    ASCIIDOC gitk.xml
    ASCIIDOC gitweb.xml
    ASCIIDOC scalar.xml
    ASCIIDOC gitattributes.xml
Inconsistency detected by ld.so: ../sysdeps/x86_64/dl-machine.h: 487: elf_machine_rela_relative: Assertion `ELFW(R_TYPE) (reloc->r_info) == R_X86_64_RELATIVE' failed!
make: *** [Makefile:354: gitattributes.xml] Error 127
make: *** Waiting for unfinished jobs....
make: Leaving directory '/build/git-2.43.2/Documentation'
/nix/store/nsk8w4bjma96m0scgmawhi4sr76a52dv-stdenv-linux/setup: line 131: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/fnq38wkliyb1l955wgwhcanvjakfmmpf-git-2.43.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/yckjsgkaahxnms62l4h2fmz1hzwy9h1a-python3.11-hatch-vcs-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j2b72650pfny9rd86sv0dlkrf66p5n4i-python3.11-execnet-2.0.2.drv' failed to build
[...]
error: 22 dependencies of derivation '/nix/store/03f1wyhklhg9z1lhhlng030868fajiz3-hpack-0.35.2.drv' failed to build
error: 16 dependencies of derivation '/nix/store/sbzi39a7jfaf6b778rphiidgqi0l8pxi-cabal2nix-2.19.1.drv' failed to build
error:
       … while calling the 'head' builtin

         at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/attrsets.nix:1541:11:

         1540|         || pred here (elemAt values 1) (head values) then
         1541|           head values
             |           ^
         1542|         else

       … while evaluating the attribute 'value'

         at /nix/var/nix/profiles/per-user/root/channels/nixos-unstable/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: 1 dependencies of derivation '/nix/store/2jlcl5iz01zrphf1mvwkcszzccshad03-cabal2nix-cachix.drv' failed to build
```

nix-info:

```
[zorrobert@NixOS:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 24.05 (Uakari), 24.05pre586498.0e74ca98a74b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos-unstable`
