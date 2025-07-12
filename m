From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 16:03:43 +0000
Message-ID: <424558.c3065743727@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065743727
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn’t work without flake-parts either, though:

Indeed. And the irritating lack of implicit coercion there is part of what flake-parts is trying to improve. This isn't really about apps, though, it's about the ability of nix code to deal intelligently with a wide variety of inputs, specifically derivation-type inputs. Regardless of whether `lib.getExe` is the vehicle for it, the ability to distinguish a `writeScript` from a `writeScriptBin` or other package by inspection, and do a sensible thing in both cases, is ultimately needed for creating certain kinds of pleasant interfaces.

> after all there is no disadvantage at all to using the *Bin form here (beyond the general confusion that this wonky conversion on the flakes-part end causes).

Except the hiccup. The fact that the first thing I would think to use doesn't work. That the thing that *does* work is conceptually backwards, even if that has no particular practical downside. (Or in the case of the quote-antiquote solution, irritatingly roundabout and obtuse. I know some nix linters even mark that one as a mistake.) That I need more in-depth knowledge (which I have, but many are a lot fuzzier on, and more and more so as nix gains wider adoption) to navigate around the obstacle, when the obstacle didn't need to exist in the first place. These are the things that make a language hard to work with, hard to learn, and just generally a pain. Reducing pain points is good, even minor ones.

Let me turn this around the other way. What actual problem is there with letting this work? What breaks, or gives people the wrong impression, or blocks a future change? It sounds like your issue falls into the "gives people the wrong impression" category, but can you be specific?

> Honestly, though, I’m not sure what the point of apps is meant to be.

Admittedly, their legitimate uses are pretty niche. I use one for flashing my qmk keyboard firmware. The firmware itself kind of fits in `packages`, but the tiny script to flash it correctly definitely would be out of place there. I still want the correct command for doing so recorded, though. Hence, apps. I think of them in terms of "actions" related to the source code, that wouldn't make sense as installed programs. Deployment mechanisms, mostly. An extra command introduced in a dev shell could also fill this role.

Regardless, as I said, this isn't really about apps. The same basic problem can exist any time nix code is being passed a "thing to run".

> I don’t consider lib.getExe a coercion – just a function with pretty well‐defined semantics, from packages of a certain structure to a path within that package.

It certainly seems like one to me when I use it... `"${foo} arg1 arg2"`... *error*... "Oh yeah, that's the wrong kind of thing"... `"${lib.getExe foo} arg1 arg2"`.

"2" is an integer. "2" is also a float. The function that turns one mapping of the concept into another mapping of the same concept is a coercion.
"git" is a package. "git" is also a command. `lib.getExe` turns the "package" mapping into the "command" mapping.

> a derivation outputting an unstructured store path is fundamentally a half‐completed kind of thing, not something that should be exposed as an end‐user consumable.

Yes, but we aren't talking about exposing one. Just making something we do expose interact more smoothly with the ones other people create (with the tools we also expose).
