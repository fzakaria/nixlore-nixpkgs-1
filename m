From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Wed, 22 Nov 2023 07:52:01 +0000
Message-ID: <265964.rc1401634869@nixpkgs.nixlore.dev>
In-Reply-To: <265964.patch.827232d6dd2b@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev> <265964.patch.827232d6dd2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#discussion_r1401634869
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -253,7 +253,20 @@ The `fileFilter` function takes a path, and not a file set, as its second argume
> [...]
> +  but this does not work because coercion of `./does-not-exist` fails,
> +  even though its existence would have no influence on the result.
> +  - (+) This is dangerous, because you wouldn't be protected against typos anymore.
> +    E.g. when trying to prevent `./secret` from being imported, a typo like `difference ./. ./sercet` would import it regardless.
> +  - (+) `difference ./. (maybeMissing ./does-not-exist)` can be used to do this more explicitly.
> +  - (+) If this [was implemented](https://github.com/NixOS/nixpkgs/pull/267091) with minimal changes to the current internal representation,
> +    `difference ./. (difference ./foo ./foo/bar)` would not error anymore if `./foo/bar` doesn't exist, even though it should always be included.
> +    This could be fixed, but would require significant changes to the internal representation.

```suggestion
  - (+) With the current internal representation,  `difference ./. (difference ./foo ./foo/bar)` would not error anymore if `./foo/bar` doesn't exist, even though it should always be included.
    This could be fixed, but would require significant changes to the internal representation that are not worth the effort and the risk of introducing implicit behavior.
```
