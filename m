From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dfhack: 50.13-r1.1 -> 50.13-r3 (+ Darwin eval fix)
Date: Thu, 06 Jun 2024 19:47:24 +0000
Message-ID: <317116.c2153286713@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116#issuecomment-2153286713
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the error I get on latest nixpkgs unstable (slightly different from what it was when I reported the eval issue)
```
❯ nix build "nixpkgs/nixpkgs-unstable#dwarf-fortress" --impure
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'dwarf-fortress-50.13'
         whose name attribute is located at /nix/store/jlj7imlwrqyld3jgy01v7ljll6dgxvj1-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'dfInit' of derivation 'dwarf-fortress-50.13'

         at /nix/store/jlj7imlwrqyld3jgy01v7ljll6dgxvj1-source/pkgs/games/dwarf-fortress/wrapper/default.nix:152:3:

          151|
          152|   dfInit = substituteAll {
             |   ^
          153|     name = "dwarf-fortress-init";

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Unsupported dfPlatform: osx
```

Here is the error I get on this branch
```
❯ nix build "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress" --impure
error: builder for '/nix/store/l9q9qwhlpa9kcba1csn7vrvr81j3l5am-dwarf-fortress-0.47.05.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/b4qyxln23kl3z19p968iiahvz9d1jg1i-df_47_05_osx.tar.bz2
       > source root is .
       > setting SOURCE_DATE_EPOCH to timestamp 1611875074 of file ./df_osx/libs/SDL_ttf.framework/Versions/A/SDL_ttf
       > Running phase: patchPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > chmod: cannot access '/nix/store/6a0kim3gxcq0k4sqirl8b9yydmzs6d5c-dwarf-fortress-0.47.05/dwarfort.exe': No such file or directory
       For full logs, run 'nix log /nix/store/l9q9qwhlpa9kcba1csn7vrvr81j3l5am-dwarf-fortress-0.47.05.drv'.
error: 1 dependencies of derivation '/nix/store/1j3g8p1x6cd4pmamsl2acs96j4xhrpxj-dwarf-fortress-base-env-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fy9h60ga26acl3wmkks5kmf0skgfsfr3-dwarf-fortress-env-0.47.05.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yyykdw7a06lycs80pjhv86y3xxybszvk-dwarf-fortress-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kzins3g9dfdkm73hxakfrjqfnx2i8zld-dwarf-fortress-0.47.05.drv' failed to build
```
System info
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.5.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(fmoda3): `""`
 - channels(root): `"nixpkgs-21.11pre329302.d14ae62671f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
