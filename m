From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: add overriding methods
Date: Mon, 07 Jul 2025 16:58:01 +0000
Message-ID: <421480.c3045930770@nixpkgs.nixlore.dev>
In-Reply-To: <421480@nixpkgs.nixlore.dev>
References: <421480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421480#issuecomment-3045930770
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It happens as part of an evaluatability test of reachable attributes in `nixpkgs` I run time to time locally: https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html

I don't think `extend` is a valid function here. It does not get called via `eval` here either: it only gets evaluated (as a lambda) and fails.

```
$ nix repl -f .

nix-repl> builtins.isFunction bind.tests.kubernetes-dns-multi-node.extend
error:
       … while calling the 'isFunction' builtin
         at «string»:1:1:
            1| builtins.isFunction bind.tests.kubernetes-dns-multi-node.extend
             | ^

       … while evaluating a branch condition
         at nixos/tests/all-tests.nix:23:5:
           22|     val:
           23|     if isAttrs val then
             |     ^
           24|       if hasAttr "test" val then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'extend' called without required argument 'modules'
       at nixos/lib/testing/call-test.nix:31:7:
           30|     passthru.extend =
           31|       args@{
             |       ^
           32|         modules,
```
