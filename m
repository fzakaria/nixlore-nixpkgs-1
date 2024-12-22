From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerdfonts - error: cannot download UbuntuMono.tar.xz from any mirror
Date: Sun, 22 Dec 2024 13:10:53 +0000
Message-ID: <367360.c2558452053@nixpkgs.nixlore.dev>
In-Reply-To: <367360@nixpkgs.nixlore.dev>
References: <367360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367360#issuecomment-2558452053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:laughing: @rc-zb did you imagine there would be so many bug reports after https://github.com/NixOS/nixpkgs/pull/354543 ?

> 1. nix-shell -p nerdfonts

On my machine, I get:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/h5v6brw3yj14b52a58imzjm3mid6scsz-source/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'
         at /nix/store/h5v6brw3yj14b52a58imzjm3mid6scsz-source/pkgs/stdenv/generic/make-derivation.nix:383:7:
          382|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          383|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          384|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: nerdfonts has been separated into individual font packages under the namespace nerd-fonts
```
Are you sure you are using the Nixpkgs revision you showed in the bug report?
