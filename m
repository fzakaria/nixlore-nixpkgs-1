From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should "unused code" that are "useful" in a file be removed (or commented out)?
Date: Sun, 03 Nov 2024 23:33:27 +0000
Message-ID: <331085.c2453619837@nixpkgs.nixlore.dev>
In-Reply-To: <331085@nixpkgs.nixlore.dev>
References: <331085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331085#issuecomment-2453619837
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was reminded of the Case 3 situation about default values while working on one of my PRs and wanted to write down some thoughts. (Maybe there's a more appropriate place to post this, but I couldn't find it.)

I've realized that there's an alternative that is much simpler to mentally process than the `?`-based default values.

Let's say you wanted to write a wrapper for `mkDerivation` that just applies some default values.

Instead of doing
```nix
{ stdenv }:

{
  a ? "a_default",
  b ? "b_default",
}@args:

stdenv.mkDerivation args
```
which wouldn't work, since the defaults don't get inherited by args,
you would instead do
```nix
{ stdenv }:

_args:

let
  args = {
    a = "a_default";
    b = "b_default";
  } // _args;
in

stdenv.mkDerivation args
```

In my experience it's simply wrong to combine `?` with `@`. Using only one of the two is fine, but together they are just too error-prone.

---
Note: this example didn't have any required attributes.
You could do `{ c, ... }@args:` if `c` was required.
Or maybe just keep `args:` and add `c = throw "c value needs to be set!"` to the defaults, though that might be a bit too weird.
