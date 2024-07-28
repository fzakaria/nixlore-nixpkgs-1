From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Sun, 28 Jul 2024 03:25:26 +0000
Message-ID: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently nixf-tidy (and nixd, of course) has some limitations for `with`:

1. Cannot use variables outside the `with` expression (`let foo = "foo" in with bar; [ foo sthInsideBar ]`).
2. Cannot make the `with` expression unused (`with bar; []` `with bar; [ sthOutsideBar ]`).

The first one seemed a bit strict, and we already have a lot of "anti-patterns" in Nixpkgs, so I disabled it for now. @inclyc also wants to remove this check from nixf itself. The second one is also a bit problematic, because when people abandon packages, they write `maintainers = with lib.maintainers; [ ];` which won't go through `nixf-tidy`, but since this is not so obvious, I choose to leave it alone and wait for others' feedback.

The question now is: can we come up with some better rules?

Some ideas, after discussing with @inclyc 

1. Ban `meta = with lib;`, so if the linter sees `meta`, it forbids using `with lib` to enclose the following expression. This is effective but a bit too non-universal
2. Ban `with` expression on "top level", e.g. at the top of expressions in a file, or directly behind function arguments. This is pretty good, but may not be very friendly to small files.
3. Ban nested `with` expression at all, like `with a; with b;`, but it's also not very friendly.
4. Ban nested `with`, where the second argument comes from the first, like `with a; with bFromA`, this can also be controversial and requires a bit of evaluation involved, not just parsing

This is what we have come up with so far, hope you can provide more ideas!

Related: https://github.com/NixOS/nixpkgs/issues/292468

CC @inclyc @AndersonTorres @lolbinarycat @eclairevoyant @infinisil @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/330563
