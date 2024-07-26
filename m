From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.strings.concatMapAttrsStringSep: init
Date: Fri, 26 Jul 2024 12:02:17 +0000
Message-ID: <330010.c2252615367@nixpkgs.nixlore.dev>
In-Reply-To: <330010@nixpkgs.nixlore.dev>
References: <330010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330010#issuecomment-2252615367
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`concatMapStringsSep` has put us on a [slippery slope](https://wiki.haskell.org/Fairbairn_threshold), but I have to acknowledge that this is a very very common pattern that always causes some dissonance when trying to figure out how to actually do this, so I'm not opposed.
I'm wondering though, whether this name actually makes it easier to remember.

### Brainstorming

I'm trying to think what's the problem we're generally trying to solve. I think it's
1. calling multiple functions is annoying
2. writing trivial folds is annoying, because you have to write both pieces: the operator and the null element, or the operator and empty case
3. have a coherent scheme for composing all these operations

(1) could be solved with the pipe operator
(2) could be solved with a little monoid-inspired library, whose use would look like
```nix
reduce.fromAttrs (reduce.concatStrings) attrs
reduce.mapAttrs (reduce.concatSep "-") (k: v: f k v) attrs
reduce.fromList reduce.concatStrings [ "a;" "b;" ]
reduce.fromList reduce.lines [ "a" "b" ]
reduce.map reduces.lines (x: "${x};") [ "a" "b" ]
```
The `reduce` library consists of two functions and constants that produce "reducers" and a set of functions that take a data structure and apply a reducer.
A reducer could be a pair of a binary operation and the empty value, or a binary operation and the initial value.

However, this is not actually more expressive than a pipe like this
```nix
attrs
  |> mapAttrs (k: v: f k v)
  |> concatStringsSep "\n"
```
or potentially
```nix
concatStringsSep "\n" <| mapAttrs (k: v: f k v) <| attrs
```
compare:
```nix
concatMapStringAttrsSep "\n" (k: v: f k v) attrs
```
So it is shorter, but it is also harder to change the processing pipeline.
For example, making the strings unique can be easy:
```nix
concatStringsSep "\n" <| unique <| mapAttrs (k: v: f k v) <| attrs
```
Whereas with `concatMapStringAttrsSep` my brain would enter a [pipeline stall](https://en.wikipedia.org/wiki/Pipeline_stall), having to rethink the whole expression.

Of course we don't quite have pipe operators yet.
1. Merge as experimental feature ([links](https://github.com/NixOS/rfcs/pull/148#issuecomment-2252069513))
2. Release Nix (Nix 2.24 due now)
3. Try it out, agree on syntax and semantics, merge [RFC 148](https://github.com/NixOS/rfcs/pull/148), release as non-experimental
4. Wait for Nixpkgs to bump `lib/minver.nix`. There's 2.3 hold-outs in the community, so may have to compromise on a backport and point release.

So until we have that, we need parentheses
```
concatStringsSep "\n" (mapAttrs (k: v: f k v) attrs)
# or
concatMapStringAttrsSep "\n" (k: v: f k v) attrs
# and, for reference
concatStringsSep "\n" (unique (mapAttrs (k: v: f k v) attrs))
```
### Conclusion

Not a big fan, but I'd like to move forward with this in the meanwhile, I will probably use it, but eventually I'd like to get rid of it.

(At least in terms of actual use; not sure about deprecation. I'd prefer for a linter to suggest it, rather than spewing out warnings)
