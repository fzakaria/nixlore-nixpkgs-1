From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Wed, 31 Jul 2024 08:24:38 +0000
Message-ID: <318034.c2259946676@nixpkgs.nixlore.dev>
In-Reply-To: <318034@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#issuecomment-2259946676
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsZig` seems to have a similar problem:

```
$ nix build --no-link -f. pkgsZig.ccacheWrapper
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at pkgs/top-level/all-packages.nix:17992:19:
        17991|   # should be owned by user root, group nixbld with permissions 0770.
        17992|   ccacheWrapper = makeOverridable ({ extraConfig, cc }:
             |                   ^
        17993|     cc.override {

       … while evaluating a branch condition
         at lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called with unexpected argument 'cc'
       at pkgs/development/compilers/zig/cc.nix:1:1:
            1| {
             | ^
            2|   lib,
```
