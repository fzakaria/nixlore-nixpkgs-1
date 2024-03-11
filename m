From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Remove top level `with lib;` and `with import ...` in `pkgs/top-level/`
Date: Mon, 11 Mar 2024 22:18:44 +0000
Message-ID: <293835.c1989544419@nixpkgs.nixlore.dev>
In-Reply-To: <293835@nixpkgs.nixlore.dev>
References: <293835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293835#issuecomment-1989544419
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to add for consideration, that locally qualified calls to `lib` have a crucial advantage over `let ... inherit`: they scale better because they don't require updates in two locations. If you remove the last instance of a name or add a new one, you have to go up and update the `let ... inherit` block. Unqualified calls make the code more concise, but brevity doesn't always improve readability. For instance, I'd strongly advise against unconditional eta-reduction because in my experience that adds cognitive overhead when reading code.
> 
> Removing top-of-file `with` is definitely an improvement to readability, regardless what it's replaced by, but we should at least ask around before doing wholesale changes. In particular I'd like to have @infinisil's and @roberth's opinion on this.

One of the reasons I'm doing PR-by-PR changes instead of [a tree-wide PR](https://github.com/NixOS/nixpkgs/pull/209325) is precisely to have these conversations and get rough agreement, so I'm delighted to have the conversation, especially at the beginning of the effort.

On the topic of `lib.thing` vs. `thing`.

The number one thing I find clarifying is that there's one way to access the same symbol. For some reason, this cuts through the thicket of aliasing for me in a way little else does. I also prefer a bunch of use statements at the top of a file in Rust to `crate::symbol1`, `crate::symbol2` for the same reason. As I read the file, usually from top to bottom, it's a statement that "in this house we use the following things".

In that way, it's similar to the argument list in a `callPackage`-style package: it's the necessary prelude to what comes next.

I'll note that the argument that "you have to change it in two places, and it's hard to remember to do so" applies equally to `callPackage`-style packages, where the dependencies are first mentioned at the top of the file, and are then used in the body, sometimes at a large remove. 

As in that case, the impact should the user fail to remove the extra `inherit`ed symbol is low: it's dead code, but not much of it, and not a real tripping hazard.

But I'm quite open to other points of view. In particular, `lib.thing` for very short names (looking at you, `lib.or`) might be more readable.

You did say one thing that I didn't picture a code example for:

> I'd strongly advise against unconditional eta-reduction

Could you say more about what that looks like?
