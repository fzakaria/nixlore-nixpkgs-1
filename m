From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: fix when gobject-introspection unsupported
Date: Sat, 17 Aug 2024 06:27:01 +0000
Message-ID: <334811.c2294686202@nixpkgs.nixlore.dev>
In-Reply-To: <334811@nixpkgs.nixlore.dev>
References: <334811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334811#issuecomment-2294686202
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 8b3a4a617e545284622226cc10b32f0e82a571f0 `bluez: fix when gobject-introspection unsupported` broke `systemd.tests.cross` eval in `staging` as:
```
$ nix build --no-link -f. systemd.tests.cross
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'systemd-aarch64-unknown-linux-gnu-256.4'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'systemd-aarch64-unknown-linux-gnu-256.4'
         at pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: infinite recursion encountered
       at pkgs/top-level/splice.nix:37:9:
           36|         inherit name;
           37|         value =
             |         ^
           38|           let
```
