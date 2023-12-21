From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `filterAttrsRecursive` improvements, `filterAttrsRecursiveTopDown` and `filterAttrsRecursiveBottomUp`
Date: Thu, 21 Dec 2023 14:38:28 +0000
Message-ID: <275753.r1793060608@nixpkgs.nixlore.dev>
In-Reply-To: <275753@nixpkgs.nixlore.dev>
References: <275753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275753#pullrequestreview-1793060608
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial review.

# Thoughts

### Trees

We've (previously?) entered tree transformation territory without defining what a tree is.
The trouble with what I would call attribute trees in Nix is that the data structure does not indicate where the tree ends, and other objects begin.
The solution is to ask for predicate functions that discriminate between nodes and leaves.
Users may or may not realize the trouble they're in, so it would be very helpful to give them a mental framework for thinking about attribute trees not as a data structure that just works, but a "virtual" structure defined by a predicate.
This idea is necessary, and by recognizing it, we could perhaps structure the attribute tree library better.

### Tree data structure

To make it unambiguous, it would be best to also define well-structured trees that have simpler laws (not involving the predicate everywhere), which probably only few people will want to use. That's unfortunate, but better than letting users and `lib` developers think chaotically about this idea without a name.
A well structured tree would look like:
```nix
# type Tree a = { children : AttrsOf (Tree a) } | { leaf : a }
{
  children.a.leaf = 1;
  children.b.children.c.leaf = 2;
} # : Tree Int
```
Not fun to enter, but completely unambiguous.

### `map` on trees

The bottomUp and topDown terminology also applies to "map"-like operations.
There's an opportunity for reuse and/or generalization, also considering the "virtual tree" or predicate tree idea from before.
I'd like for this to be explored before accepting these tree filter functions.
