From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] Avoid top-level `with` in `pkgs/development`
Date: Wed, 20 Mar 2024 00:04:01 +0000
Message-ID: <297289.c2008371168@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289#issuecomment-2008371168
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback, @sternenseemann. 

The change ought to be reviewed in three ways:

1. By judging the rebuild count. There is no semantic change.
2. By looking through the files to see the pattern. It's quite mechanical.
3. By reading through the linked issues. You'll see that many similar changes to reduce the number of `with` expressions at a top-level scope have been merged.

Here's [the discourse post](https://discourse.nixos.org/t/removing-most-uses-of-top-level-with/41233) where I announced my intent to embark on this refactor.

As to the multiple ways to do it: there are only two ways to remove top-level with. Suppose we're talking about `with foo;`. 

The first way is to replace every location that got its symbols from `foo` with `foo.symbol` where previously there was just `symbol`. This induces a change everywhere in the file and makes longer symbols everywhere. It's also nigh impossible to do mechanically, and therefore is error-prone.

The second way is the one I've used here. `with foo` is replaced with `let inherit (foo) all used symbols; in`. This contains the change to the top of the file, is able to be performed mechanically, and directly corresponds to the previous semantics.

I am able to do multiple PRs; if I've misjudged on the correct size of a PR, I apologize. The other ways has its downside as well: people don't like a flood of PRs either!
