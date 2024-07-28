From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 14:18:01 +0000
Message-ID: <330589.c2254535788@nixpkgs.nixlore.dev>
In-Reply-To: <330589@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#issuecomment-2254535788
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry.  I somehow missed this.

> > Actually, those variables in `generic.nix` are not "unused". They are passed to `stdenv.mkDerivation` and are used there. 😅
> 
> I just kindly ask how they are passed to `stdenv.mkDerivation` ? 
> 

In `generic.nix`, `pname` and `version` is implicitly passed to `stdenv.mkDerivation` with the help of `lib.adaptMkDerivation`.  Note `// removeAttrs args handledArgs`.  Please have a look at `lib.adaptMkDerivation`.

> Maybe we can explicitly use it in the attrset like `{ inherit files; }` ?

Note that `files` is not in `generic.nix`.

> > It is indeed a hard thing for a parser to understand.
> 
> The parser can only understand the variable being used directly by other variables but not do heavily value tracking about how the names are used. There are indeed some cases where function formals (a.k.a parameters) in nix language they are used in `builtins.functionArgs`, in such case we can ignore the warnings emitted.
> 
> > These unused parameters serve as the interface and documentation of the build helper, providing information about the expected parameters to both and the Nix interpreter and people reading the Nix expression
> 
> I don't think they do exactly provide "expected parameters" to _Nix interpreter_ in this case, because we can remove it without having any side-effect.

By "providing information about the expected parameters to both the Nix interpreter", I mean you can check `lib.functionArgs emacs.pkgs.melpaBuild` in the repl.  I already gave an example there.

> If they are the part of documentation why shouldn't they go under `/** */` as per [RFC 0415](https://github.com/NixOS/rfcs/pull/145)?

Someone has to write the doc string.  Someone also has to make the doc system render these nix files.  I may do these things in the future, but not now.
