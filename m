From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats.kdl: init
Date: Thu, 14 Mar 2024 11:07:01 +0000
Message-ID: <295211.c1997189500@nixpkgs.nixlore.dev>
In-Reply-To: <295211@nixpkgs.nixlore.dev>
References: <295211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295211#issuecomment-1997189500
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come we're depending on an external application to convert to kdl? It's fairly trivial to do in pure nix - and this has the advantage of letting you use the serialized kdl document within nix code without requiring import-from-derivation.

I know this, because i maintain a module for an application with a kdl config, and i use this approach to generate the kdl document: https://github.com/sodiboo/niri-flake/blob/fcc9ec28393f76d269a58db18f6c48595a0da56d/kdl.nix

Note that my implementation makes a couple opinionated decisions that may be somewhat unfit for nixpkgs (since i'm only catering to one application). But the actual serialization should be just about the same, though, as the internal representation is nearly identical.

---

What about [type annotations](https://github.com/kdl-org/kdl/blob/main/SPEC.md#type-annotation)? (note that in my case, the application i target explicitly rejects any documents with type annotations, so my implementation pretends they do not exist)

@AgathaSorceress mentions in a [previous comment](https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-1453525659) that they couldn't represent comments or type annotations in a good way. I conjecture, that it shouldn't be too hard to represent them in a way that we can serialize: simply replace all `kdl-value` with `{ type = nullOr identifier; value = kdl-value; }`, and add a `type` field to the nodes. Yes, this internal representation is less "nice" that way, but it's necessary to fully represent KDL's data model in nix. When actually "writing" kdl documents within nix, you will likely use helper functions that can abstract away this field entirely for use cases where it is unwanted, so such code need not worry about type annotations unless the target application's configuration file actually considers them signficant

Comments are much less important, given that they are not significant for KDL's data model, but if we must support slashdash comments, we could totally have some attribute like `commented = true;` that is fairly trivial to implement. "freeform" comments (i.e. starting with `//` or delimited by `/* */`) are less feasible. We could have the `children` field be an array of kdl-nodes or some "comment" object (either a string, or disambiguated by e.g. `_type` field), but i find that to be unnecessary given that the only KDL consumer i know of that doesn't outright ignore comments is XML-in-KDL, and even that has an escape hatch with `!` nodes.
