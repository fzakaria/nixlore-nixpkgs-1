From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update conventions with repl examples and function (in|out)puts
Date: Mon, 15 Jan 2024 04:10:58 +0000
Message-ID: <280520.c1891272647@nixpkgs.nixlore.dev>
In-Reply-To: <280520@nixpkgs.nixlore.dev>
References: <280520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280520#issuecomment-1891272647
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzm3r 
In my opinion, the changes I made do address the issue. From what I understood, this seems to be your problem with this PR:
> ...has the potential to influence new PRs which choose to change existing f :: A -> B -> C information to **relying on the Input/Output header structure alone to convey information**

And I have already addressed in the PR that the headers are there for navigational purposes, and they **don't** force the content to be written in any specific way. Anyone can still write `f :: A -> B -> C` in the documentation, but when talking about the inputs specifically, it would be best if they put it under a header. This doesn't mean `f :: A -> B -> C` shouldn't exist. These aren't conflicting things. `f :: A -> B -> C` is content, the headers exist to help navigate the manuals.

The need for headers is way less pronounced in the `nixpkgs.libs` section of the manual (because those are usually short), but it's definitely needed in many other places in the manual, because there are a lot of utility functions that handle a **lot** of stuff behind the scenes.

> Please provide an explanation of why headers will help readers

1. Headers have anchor links that people can use to jump to a specific part of the document, and use in links for other people as well.
2. Manuals are used more as a consultation device. [This section](https://diataxis.fr/reference/#reference-as-description) of the diataxis framework page helps here. Because of that, making things consistent by having headers that are standardised across the manual helps people quickly consult it.

> Most function documentation styles, in most languages (e.g. Rust or Haskell) do not use headers.

The Rust documentation uses headers. I picked a random page there for `std::string::String`. Note how it has "Examples", "Errors", "Panics" (and so on...) headers for a lot of the functions:
- [Examples for new()](https://doc.rust-lang.org/std/string/struct.String.html#examples-1)
- [Examples for with_capacity()](https://doc.rust-lang.org/std/string/struct.String.html#examples-2)
- [Errors for from_utf8()](https://doc.rust-lang.org/std/string/struct.String.html#errors)
- [Examples for from_utf8()](https://doc.rust-lang.org/std/string/struct.String.html#examples-3)

Notably, the Rust documentation doesn't have an "Inputs" header because most of its functions don't have arguments with 10+ different attributes like [dockerTools.buildImage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L508-L545), for example. Python's functions sometimes have a large number of arguments, and in my opinion it's a really bad experience to navigate their docs. Note that even then, they also have some similarities with the conventions in this PR, for example how they move examples to be the last part of each unit they're documenting: [examples for regular expressions](https://docs.python.org/3/library/re.html#regular-expression-examples), [examples for datetime](https://docs.python.org/3/library/datetime.html#examples-of-usage-datetime).

> 0. Please clarify, in the first post of this PR, what precisely was agreed upon in team meetings as to what the goal of this document is.

Done.

> 3. Please consider improving the structure of headerless styles, as an alternative to headers.

As I wrote already, these are not conflicting things.

> 2. Please do not select a convention, without a summary of existing function input/output styles, and some analysis of their pros and cons. (In particular, of headerless styles.)

I believe I've already addressed that what you're calling a "headerless style" relates to the content of the documentation, not to its structure, and those are not conflicting things.

As for selecting a convention, this is exactly what we're doing in the documentation team meetings. I find an opportunity to standardise something in the nixpkgs manual, then I bring it to the meeting, we discuss it there, and we decide on something. And that is then documented in a PR just like this one.
We shouldn't be spending this much time arguing over the structure of stuff in the nixpkgs manual (and I'm only spending this much time replying to all of this because I think you're being genuine in your concerns and I respect that).

The good thing about the structure of something is that it can easily be changed later (as opposed to the content, which is way harder). If we find out later that some other structure is better, we can quickly move to it. We might need to adapt some text in the process, but we won't need to completely change the content of the documentation.

(and I already know this is inefficient and so on, all of this is already addressed in #278769 - I'm the one doing the work to bring consistency to the manuals, so I'll work this way, even though it seems inefficient, because it's what helps me make progress on the content as quickly as possible, which is ultimately what matters)

> 4. Please consider choosing to be clear about what ought to be included under each header. Otherwise, please explain why this document would prefer to leave what goes under each header up for grabs?

It should be up to whoever's writing the documentation to figure out what content goes where, and even whether they should stick to the convention or not. I can't predict all the possible content that goes in the manuals, but I do know that a good part of it documents utility functions, and those follow roughly the same documentation structure. Hence why a convention for following the same structure (if it makes sense, which is also to be determined by whoever's writing the documentation).

I thought this was kind of implied in the conventions, but I'll update the PR to make it clear that the conventions are about keeping a consistent structure in the manuals.

> 5. Please consider marking clearly that this document is a work in progress that does not endorse any convention yet and does not encourage its use as inspiration just yet.

This document does encourage people to use the conventions laid out in it. That's (also) why they're being documented.
