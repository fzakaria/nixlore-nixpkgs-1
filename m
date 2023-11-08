From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lib.fileset.fromSource`: init
Date: Wed, 08 Nov 2023 00:58:33 +0000
Message-ID: <261732.rc1385815437@nixpkgs.nixlore.dev>
In-Reply-To: <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
References: <261732@nixpkgs.nixlore.dev> <261732.patch.e07e80e8419f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261732#discussion_r1385815437
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -187,6 +188,24 @@ If a directory does not recursively contain any file, it is omitted from the sto
> [...]
> +  Type:
> +    fromSource :: SourceLike -> FileSet
> +
> +  Example:
> +    fromSource (lib.sources.cleanSource ./.)
> +  */
> +  fromSource = source:
> +    if ! source._isLibCleanSourceWith or false || ! source ? origSrc || ! source ? filter then

This doesn't seem to actually take `SourceLike` (although I didn't define that in words in `lib.sources`, you could perhaps tell from the code or behavior).

That type was meant to cover all source-coercible types, similar to how you allow both paths and filesets as arguments to fileset functions. In fact, it seems to be pretty much exactly that.

So what I meant to say is `lib.sources` users will probably expect to be able to use any source here, whether that's an `_isLibCleanSourceWith`, or a path value. Rejecting path values makes libraries (e.g. lang2nix) that use this fragile.

Not simplifying `fromSource ./.` to `./.` is harmless, while `{ src, ... }: f (fromSource src)` would be a bug waiting to happen.
