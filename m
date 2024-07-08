From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Mon, 08 Jul 2024 17:41:17 +0000
Message-ID: <318614.c2214801613@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2214801613
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the CMake configuration setup hook, the original implementation prepends the default flags to the `cmkeFlags` shell variable through string concatenation, inherently prone to incorrect argument separation due to spaces, tabs, or newlines inside the definition value. The revised implementation in this PR inherits such a design pattern and its inherent weakness.

This is only the case for `structuredAttrs = false`, though. Once you set `structuredAttrs = true` and use `cmakeFlags = [ ... ]` in nix, you will have an array in bash, too. And `prependToVar` already does the right thing in this case.

> We should collect command-line arguments using Bash arrays whenever possible to fix such design flaws.

Yes, but changing the `structuredAttrs = false` case is out of scope for me here - there's just way too much to fix for that everywhere.

The long term goal would be to enable structuredAttrs by default at some point - and then all the whitespace issues should already have been taken care of that way.

> In the implementation proposed by #299622, I collect flags into the `cmakeFlagsArray` Bash array. This not only fixes the space-separation issue but also integrates all flags into one global shell variable (instead of both `cmakeFlags` and `cmakeFlagsArray`), opening the possibility to extract the flag-collection functionality into an independent Bash function to be utilized by other workflows in the future.

tbh, I don't see the potential to generalize what you did there. On the contrary, this PR here does already do that generalization by providing and using the new `concatTo` in all places. One of my main goals is to provide structuredAttrs support **without** putting `if [[ -n "${__structuredAttrs-}" ]]; then` everywhere around nixpkgs. But your approach uses exactly that.

Don't get me wrong: Collecting the default argument for cmake in a bash array is **good**. It makes total sense. But the part where you want to collect everything in **one** array is what complicates it. With the base we have in this PR here, we could just do the following for cmake:

```bash
cmakeDefaultFlags = (
  "-DCMAKE_CXX_COMPILER=$CXX"
  "-DCMAKE_C_COMPILER=$CC"
  ...
)
...
concatTo flagsArray cmakeDefaultFlags cmakeFlags cmakeFlagsArray
```

This gives you the same effect regarding whitespace for the default arguments, is easier to read and avoids all explicit references to `__structuredAttrs` downstream of stdenv.
