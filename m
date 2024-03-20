From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] Avoid top-level `with` in `pkgs/development`
Date: Wed, 20 Mar 2024 23:53:52 +0000
Message-ID: <297289.c2010929639@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289#issuecomment-2010929639
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please bear with me as I learn to communicate in ways that don't start or continue arguments and debates.

As a high-level statement:

I hope through these changes to make all of nixpkgs more readable and less magic. I hope you're committed to that same goal. As @fricklerhandwerk [wrote](https://discourse.nixos.org/t/removing-most-uses-of-top-level-with/41233/2):

> Awesome, this would be a huge improvement in ease of readability! I vividly remember being thoroughly confused where names come from, and that made Nixpkgs feel like way too much magic.

What I'd appreciate is not denigrating, belittling, or claiming that this work is impossible. It's not. It's just work. And I -- we -- can do it.

<hr/>

On the semantics discussion:

What I'm trying to communicate by "directly corresponds to the previous semantics" is that any symbol `s` that was looked up from attrset `a` before this PR continues to be looked up from attrset `a` after this PR. Nothing more or less. It's a statement of _continued correctness_ in the face of a change in lookup semantics, from implicit (`with a`) to explicit (`let inherit (a) ...; in`).

Emphasis on the **corresponds**. 🙂

As Maralorn points out, that does take some deftness to avoid shadowing. My way to avoid this is two-fold:

1. Look through each of the symbols chosen by the tool. Since the tool has a false-negative problem -- it'll inherit a symbol that isn't actually used as a symbol -- I have to do this anyway.
2. If any of them were passed as an argument to the function (say, in `callPackage` style), remove or rescope. This one happens a good amount.
3. If any of them are within a `with` block (very uncommon), check whether that `with` expose the same name. If it's `lib`, this is also quite unlikely. Remove or rescope if so.

<hr/>

As for this PR, I'm closing it and splitting it up into more PRs per the feedback in this thread. I look forward to a more targeted discussion in those PRs.
