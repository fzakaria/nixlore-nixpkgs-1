From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Wed, 22 Nov 2023 15:28:15 +0000
Message-ID: <265964.rc1402238640@nixpkgs.nixlore.dev>
In-Reply-To: <265964.patch.827232d6dd2b@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev> <265964.patch.827232d6dd2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#discussion_r1402238640
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -253,7 +253,15 @@ The `fileFilter` function takes a path, and not a file set, as its second argume
> [...]
> +
> +- (-) Sometimes you want to remove a file that may not always exist using `difference ./. ./does-not-exist`,
> +  but this does not work because coercion of `./does-not-exist` fails,
> +  even though its existence would have no influence on the result.
> +  - (+) This is dangerous, because you wouldn't be protected against typos anymore.
> +    E.g. when trying to prevent `./secret` from being imported, a typo like `difference ./. ./sercet` would import it regardless.
> +  - (+) `difference ./. (maybeMissing ./does-not-exist)` can be used to do this more explicitly.
> +  - (+) With the current internal representation,  `difference ./. (difference ./foo ./foo/bar)` would not error anymore if `./foo/bar` doesn't exist, even though it should always be included.

It wasn't clear that this was in the context of a hypothetical (or actually non-accepted) implementation.

```suggestion
  - (+) `difference ./. (difference ./foo ./foo/bar)` should report an error when `./foo/bar` does not exist ("double negation"). Unfortunately, the current internal representation does not lend itself to a behavior where both `difference x ./does-not-exists` and double negation are handled and checked correctly.
```
