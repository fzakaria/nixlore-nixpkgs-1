From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtorrent: use vendored tinyxml2 for XMLRPC
Date: Sat, 07 Dec 2024 01:32:47 +0000
Message-ID: <362158.c2524745692@nixpkgs.nixlore.dev>
In-Reply-To: <362158@nixpkgs.nixlore.dev>
References: <362158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362158#issuecomment-2524745692
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updateScript doesn't eval, which broke part of the nixpkgs-update bot that tries to run every updateScript.
```
$ nix-shell maintainers/scripts/update.nix --argstr package rtorrent
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'
         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:230:3:
          229|   '';
          230|   shellHook = ''
             |   ^
          231|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'rev-prefix'
       at /home/zowoq/nixpkgs/pkgs/common-updater/unstable-updater.nix:15:1:
           14|
           15| { url ? null # The git url, if empty it will be set to src.gitRepoUrl
             | ^
           16| , branch ? null

```
