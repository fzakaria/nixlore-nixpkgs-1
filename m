From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtorrent: 0.9.8-unstable -> 0.10.0
Date: Fri, 04 Oct 2024 03:18:17 +0000
Message-ID: <345364.c2392715828@nixpkgs.nixlore.dev>
In-Reply-To: <345364@nixpkgs.nixlore.dev>
References: <345364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345364#issuecomment-2392715828
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither of these update scripts eval, which broke part of the `nixpkgs-update` bot that tries to run every updateScript.

```
$ nix-shell maintainers/scripts/update.nix --argstr package libtorrent
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:229:3:

          228|   '';
          229|   shellHook = ''
             |   ^
          230|     unset shellHook # do not contaminate nested shells

       error: function 'anonymous lambda' called with unexpected argument 'tagPrefix'

       at /home/zowoq/nixpkgs/pkgs/common-updater/git-updater.nix:6:1:

            5|
            6| { pname ? null
             | ^
            7| , version ? null
```

```
$ nix-shell maintainers/scripts/update.nix --argstr package rtorrent
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/zowoq/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/zowoq/nixpkgs/maintainers/scripts/update.nix:229:3:

          228|   '';
          229|   shellHook = ''
             |   ^
          230|     unset shellHook # do not contaminate nested shells

       error: function 'anonymous lambda' called with unexpected argument 'tagPrefix'

       at /home/zowoq/nixpkgs/pkgs/common-updater/git-updater.nix:6:1:

            5|
            6| { pname ? null
             | ^
            7| , version ? null
```
