From: "lydell" <lydell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elmPackages.elm: use ghc96
Date: Mon, 08 Jan 2024 10:40:14 +0000
Message-ID: <277326.rc1444429579@nixpkgs.nixlore.dev>
In-Reply-To: <277326.patch.910829801085@nixpkgs.nixlore.dev>
References: <277326@nixpkgs.nixlore.dev> <277326.patch.910829801085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277326#discussion_r1444429579
X-GitHub-Login: lydell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm.nix b/pkgs/development/compilers/elm/packages/elm.nix
> @@ -11,8 +11,8 @@ mkDerivation {
>    version = "0.19.1";
>    src = fetchgit {
>      url = "https://github.com/elm/compiler";
> -    sha256 = "1rdg3xp3js9xadclk3cdypkscm5wahgsfmm4ldcw3xswzhw6ri8w";
> -    rev = "c9aefb6230f5e0bda03205ab0499f6e4af924495";
> +    sha256 = "1h9jhwlv1pqqna5s09vd72arwhhjn0dlhv0w9xx5771x0xryxxg8";
> +    rev = "2f6dd29258e880dbb7effd57a829a0470d8da48b";

I’m a bit late to the game (and I don’t even use Nix, I just ended up here 😄), but this is _not_ the commit that the any official Elm binaries was built from.

All binaries except the new macOS arm64 binary are built from https://github.com/elm/compiler/commit/c9aefb6230f5e0bda03205ab0499f6e4af924495 (the removed commit in this diff), but new equivalent ones could be built the same way that the macOS arm64 one was built, so that doesn’t matter.

With that out of the way, how was the macOS arm64 binary built then? It’s built from the good old https://github.com/elm/compiler/commit/c9aefb6230f5e0bda03205ab0499f6e4af924495 commit, plus just this commit: https://github.com/elm/compiler/commit/0421dfbe48e53d880a401e201890eac0b3de5f06

How can I know that? Because I was involved in making unofficial macOS arm64 binaries. In early attempts, we created it from latest `master`. Then we ran into two edge cases:

- An elm-watch snapshot test containing an Elm error message started failing, because the snapshot was made with the x86 binary but our new arm64 binary had this fix in it: https://github.com/elm/compiler/commit/b5905470bea41bead435edd9f1b11b33ad8625c6. Having a typo-fixed error message is of course good, but it shows that the binaries aren’t equivalent and that the official arm64 wasn’t built with all commits on master because it also has the typo.
- This one is more important: Some change on master since the 0.19.1 has ever so slightly changed in which order some declarations in the compiled JS are emitted. This caused some hard-to-debug CI failures for me, where a hash matched on my macOS arm64 computer, but not on x86 GitHub Actions. I guess that shouldn’t be a problem if you use Nix both locally and in CI though.

Examples:

```diff
         }, function(_v4) {
-            var limit = _v4.limit;
-            var offset = _v4.offset;
             var unit = _v4.unit;
+            var offset = _v4.offset;
+            var limit = _v4.limit;
             return _Utils_Tuple3(limit, offset, unit);
```

And:

```diff
         var $author$project$Types$TimeOfDay$toString = function(_v0) {
-            var hour = _v0.a.hour;
             var minute = _v0.a.minute;
+            var hour = _v0.a.hour;
             return A3(
```

So if you want to have Nix build binaries equivalent to the official ones, you need to take the old 0.19.1 release commit + the GHC 9 patch. That’s how Homebrew does it, btw: https://github.com/Homebrew/homebrew-core/pull/152453
