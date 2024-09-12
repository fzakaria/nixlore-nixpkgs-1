From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: ignore empty `paths` derivations containing an empty file
Date: Thu, 12 Sep 2024 17:36:42 +0000
Message-ID: <325140.c2346875451@nixpkgs.nixlore.dev>
In-Reply-To: <325140@nixpkgs.nixlore.dev>
References: <325140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325140#issuecomment-2346875451
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I like this: `buildEnv` was built to "join" multiple directories together using symlinks, so naturally it's wrong to put files into `paths`.
>
> Ignoring certain files (i.e. empty ones) for convenience seems like too much magic to me.

Currently, `buildEnv` *implicitly* treats `paths` derivations with an empty *directory* as an [identity element](https://en.wikipedia.org/wiki/Identity_element), as they do not affect the final output. However, it unintuitively does *not* treat `paths` derivations consisting with an empty *file* as an identity element, despite them also not affecting the final output.

This is a design inconsistency. Either all empty derivations should be rejected with an error or consistently treated as identity elements. Intuitively, all empty derivations should be treated as identity elements.

For reference, both [`pkgs.emptyDirectory`](https://github.com/NixOS/nixpkgs/blob/ed0fe13cc637546cad8c3ee903a23459b59f5080/pkgs/build-support/trivial-builders/default.nix#L886-L895) and [`pkgs.emptyFile`](https://github.com/NixOS/nixpkgs/blob/ed0fe13cc637546cad8c3ee903a23459b59f5080/pkgs/build-support/trivial-builders/default.nix#L877-L884) are considered to be "empty" according to their name.

> Is it really that painful to replace `touch` with `mkdir`?

Considering that `touch $out` is significantly more common than `mkdir $out` for creating empty derivations in the Nix ecosystem, replacing `touch $out` with `mkdir $out` would cause unnecessary effort on a lot of existing Nix projects.

For reference, Nixpkgs extensively uses `touch $out`:

```console
$ git checkout --quiet ed0fe13cc637546cad8c3ee903a23459b59f5080 &&
    rg 'touch (\$out|"\$out")($|[^/])' | wc --lines
301
```
