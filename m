From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox{,-beta,-devedition,-esr-128}-unwrapped: split into separated files
Date: Thu, 14 Nov 2024 21:57:59 +0000
Message-ID: <289404.c2477488999@nixpkgs.nixlore.dev>
In-Reply-To: <289404@nixpkgs.nixlore.dev>
References: <289404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289404#issuecomment-2477488999
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change refers `update.nix`, but the updater fails to find it's location:
```
$ nix-shell maintainers/scripts/update.nix --argstr package firefox-esr-unwrapped
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/slyfox/dev/git/nixpkgs-master/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at maintainers/scripts/update.nix:229:3:
          228|   '';
          229|   shellHook = ''
             |   ^
          230|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: path 'pkgs/applications/networking/browsers/firefox/packages/update.nix' does not exist
```
Missing file or a wrong path?
