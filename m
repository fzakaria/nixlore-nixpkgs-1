From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Mon, 07 Jul 2025 16:00:07 +0000
Message-ID: <421480.c3045722604@nixpkgs.nixlore.dev>
In-Reply-To: <421480@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#issuecomment-3045722604
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 63e2606ddf48204a320a34787b51182c374316c5 `nixos.runTest: Add extend, overrideTestDerivation` introduced attributes that fail to eval with error that can't be caught. For example:

```
$ nix eval --impure --expr 'with import ./. {}; bind.tests.kubernetes-dns-multi-node.extend'
error:
       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:23:5:
           22|     val:
           23|     if isAttrs val then
             |     ^
           24|       if hasAttr "test" val then

       … while calling the 'isAttrs' builtin
         at nixos/tests/all-tests.nix:23:8:
           22|     val:
           23|     if isAttrs val then
             |        ^
           24|       if hasAttr "test" val then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'extend' called without required argument 'modules'
       at nixos/lib/testing/call-test.nix:31:7:
           30|     passthru.extend =
           31|       args@{
             |       ^
           32|         modules,
```
