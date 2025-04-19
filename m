From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Sat, 19 Apr 2025 23:18:08 +0000
Message-ID: <397604.c2816901757@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2816901757
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change goes in the wrong direction: see my previous comment here [#255208 (review)](https://github.com/NixOS/nixpkgs/pull/255208#pullrequestreview-1630054255)
> 
> It is unreasonable to expect `makeBinaryWrapper` to be a drop-in replacement for `makeShellWrapper`, because shell wrappers can use shell features at runtime, e.g. make use of variable expansion to use environment variables that are only defined at runtime, whereas a binary wrapper would have to essentially reimplement a shell to get this functionality, which I don't think is desirable.
> 
> The correct interface for a binary wrapper, which would also allow arguments with whitespace, is to have an `--add-flag` (and corresponding `--append-flag`) flag that adds a _single_ _verbatim_ flag to the wrapper's command line. One can then do things like `makeBinaryWrapper --add-flag --cmd --add-flag 'lua somestuff'`.
> 
> (Making this a new, separate flag seems more realistic than changing `--add-flags`'s behaviour, given how breaking of a change this is.)



> This change goes in the wrong direction: see my previous comment here [#255208 (review)](https://github.com/NixOS/nixpkgs/pull/255208#pullrequestreview-1630054255)
> 
> It is unreasonable to expect `makeBinaryWrapper` to be a drop-in replacement for `makeShellWrapper`, because shell wrappers can use shell features at runtime, e.g. make use of variable expansion to use environment variables that are only defined at runtime, whereas a binary wrapper would have to essentially reimplement a shell to get this functionality, which I don't think is desirable.
> 
> The correct interface for a binary wrapper, which would also allow arguments with whitespace, is to have an `--add-flag` (and corresponding `--append-flag`) flag that adds a _single_ _verbatim_ flag to the wrapper's command line. One can then do things like `makeBinaryWrapper --add-flag --cmd --add-flag 'lua somestuff'`.
> 
> (Making this a new, separate flag seems more realistic than changing `--add-flags`'s behaviour, given how breaking of a change this is.)

First of all, thank you for the context, it is very useful.

While I think it unreasonable for `makeShellWrapper` and `makeBinaryWrapper` to be perfectly drop in replacements, I would think the only reason for that would be --run, and not --add-flags?

In the manual it just says "they implement the same bash functions" which is basically just incorrect?

I think it would be good for them to be compatible for the arguments they share.

But I also agree that the shell variables shouldnt be expanding.

With the shell variables expanding it would be massively breaking, and tbh I didnt realize my change did that.

I would think that if the shell variables dont expand, there shouldnt be much that breaks if anything.

[I have managed to implement that today](https://github.com/NixOS/nixpkgs/pull/397604#discussion_r2051596827), proper grouping without variable expansion or globbing, but I had to use xargs, and am working on a way to use only stdenv functions still, as I dont think xargs is in the stdenv on all systems? If I can use xargs, I have a new proposal for how to do it that doesnt expand variables.

While I agree that --add-flag would be good for makeBinaryWrapper, I think that if that were to be added, it would need to be added to makeShellWrapper as well.

But I also think that, with the addition of --add-flag for both, the difference for --add-flags would be even more confusing. In addition, its limitations are not mentioned anywhere I can find in official documentation.

Basically, at the VERY least the docs about these functions should change a lot but that doesn't feel good to me. Without types, consistency is good for making things intuitive, rather than having to read up on every difference.
