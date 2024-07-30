From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Tue, 30 Jul 2024 01:34:53 +0000
Message-ID: <330563.c2257292081@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2257292081
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a with-hater myself, my opinions are a bit radical...

My rule of thumb is to confine `with` to a single line. 
E.G. `maintainers = with lib.maintainers; [ A B C D ];` as equivalent to `maintainers = [ lib.maintainers.A lib.maintainers.B lib.maintainers.C lib.maintainers.D ];`, implying that  `maintainers = [ lib.maintainers.A lib.maintainers.B C D ];` should throw an "error".

> 1. Ban `meta = with lib;`, so if the linter sees `meta`, it forbids using `with lib` to enclose the following expression. This is effective but a bit too non-universal

Well, @\eclairevoyant found a wild example...

> 2. Ban `with` expression on "top level", e.g. at the top of expressions in a file, or directly behind function arguments. This is pretty good, but may not be very friendly to small files.

Arguments of "small files exception" are not compelling.
A small file will not suffer too much of banning an anti-pattern, since they are small, so the corrections are easier to do.

Further, I believe we do not have "small files" in Nixpkgs. In a preliminary scripting, I found an average of more than 80 lines in Nix files at `pkgs/`.

> 3. Ban nested `with` expression at all, like `with a; with b;`, but it's also not very friendly.

It is not easy to reason when the code has a nested `with`.
