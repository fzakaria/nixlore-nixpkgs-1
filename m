From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Thu, 01 May 2025 11:05:16 +0000
Message-ID: <367739.c2844651906@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-2844651906
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fetchers have two inputs, `tag` and `rev`. No matter how we refer to those inputs, it's bad for overriding. What we actually need is an **output** for the fetcher.

> I've seen many examples of tags that change format (e.g. from `"v${version}"` to just `version`) but where people forgot to change the format in the changelog. Defining the tag in only one place makes sure the changelog URL stays correct.

We have the same problem for `owner` and `repo` etc. - this also exists in two places.

Thus, I suggest to add some `passthru` arguments to the forge-fetchers:
- `src.blob` returns `"https://github.com/${owner}/${repo}/blob/${tag or rev}"`.
- `src.release` returns `"https://github.com/${owner}/${repo}/releases/tag/${tag}"` - or null, when tag is not set

We can then use those in the changelog, for example: `changelog = "${finalAttrs.src.blob}/CHANGELOG.md";`

---

Of course, now you say that this is also bad for overriding, because your overridden source might not have `blob` as passthru. But in contrast to `tag` vs `rev`, where you can only specify one of them at the same time, you can add an empty `blob` passthru to your overridden source as well. Also, it's much rarer to override with a different fetcher than with a different revision, I think.
