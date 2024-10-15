From: "skeggse" <skeggse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: wrong PYTHONPATH
Date: Tue, 15 Oct 2024 02:54:58 +0000
Message-ID: <348354.c2412704640@nixpkgs.nixlore.dev>
In-Reply-To: <348354@nixpkgs.nixlore.dev>
References: <348354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348354#issuecomment-2412704640
X-GitHub-Login: skeggse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, ok. I guess the explanation kinda makes sense (still trying to figure out this ecosystem), but how do I actually get that to work? The command provided doesn't, and my attempts to integrate it into my `shell.nix` have also been unsuccessful.

It's worth noting that - to my knowledge - there isn't a `bcc` package available on pypi.org.
```
$ nix-shell -p 'python3.withPackages (ps: [ ps.bcc ])'
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/07qksi2rpnqxxl2rbxzgifrfki698rr3-nixos-24.05/nixos/pkgs/stdenv/generic/make-derivation.nix:333:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/07qksi2rpnqxxl2rbxzgifrfki698rr3-nixos-24.05/nixos/pkgs/stdenv/generic/make-derivation.nix:380:7:

          379|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          380|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          381|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'bcc' missing

       at «string»:1:135:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (python3.withPackages (ps: [ ps.bcc ])) ]; } ""
             |                                                                                                                                       ^
       Did you mean one of bcf, bcg, bch, bap or bcdoc?
```
