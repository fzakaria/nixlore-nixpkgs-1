From: "bzm3r" <bzm3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update conventions with repl examples and function (in|out)puts
Date: Sun, 14 Jan 2024 10:24:12 +0000
Message-ID: <280520.c1890910285@nixpkgs.nixlore.dev>
In-Reply-To: <280520@nixpkgs.nixlore.dev>
References: <280520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280520#issuecomment-1890910285
X-GitHub-Login: bzm3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think your changes address the issue I raised. I tried to express this once, but made mistakes. So here's the second try.

In most places, there's a "headerless" style of documentation: e.g. [`nixdoc`](https://github.com/nix-community/nixdoc) generates [output like so](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library-strings). 

There might be other styles, including headered ones. It's worth understanding which "local styles" are already in use. The `nixos-render-doc` work *might* have had a list of existing styles in use (not easy to (re)find). 

To fix potential issues around misunderstanding of colloquialisms, note that "to ditch" means:
> To [discard](https://en.wiktionary.org/wiki/discard) or [abandon](https://en.wiktionary.org/wiki/abandon).

I will stick to discard from now on for clarity.

The convention as it stands now---even though a work in progress---has the potential to influence new PRs which choose to change existing `f :: A -> B -> C` information to **relying on the Input/Output header structure *alone* to convey information**. (There was already one discussion in the matrix around this.) This is the sense in which `f :: A -> B -> C` information may be discarded.

Therefore:

0. Please clarify, in the first post of this PR, what precisely was agreed upon in team meetings as to what the goal of this document is. 

1. Please provide an explanation of why headers will help readers. Most function documentation styles, in most languages (e.g. Rust or Haskell) do not use headers. They rely on type information alone. to act as headers. Some third party Python documentation has subtle headers, but the official ones do not. MDN Javascript documentation does. However, the MDN documentation also has an explicit/separate page *for each* function (not one long scroll-through document, for example like the current Nixpkgs manual). 

2. Please do not select a convention, without a summary of existing function input/output styles, and some analysis of their pros and cons. **(In particular, of *headerless* styles.)**

3. Please consider improving the structure of headerless styles, as an alternative to headers. 

4. Please consider choosing to be clear about what ought to be included under each header. Otherwise, please explain why this document would prefer to leave what goes under each header up for grabs? 

5. Please consider marking clearly that this document is a work in progress that does not endorse any convention yet and does not encourage its use as inspiration just yet.
