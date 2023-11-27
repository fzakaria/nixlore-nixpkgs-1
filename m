From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Mon, 27 Nov 2023 19:15:03 +0000
Message-ID: <269586.c1828462597@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1828462597
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In particular `intersectAttrs` feels like it should be a symmetric operation, something like `(a -> a -> a) -> Attrs -> Attrs -> Attrs`, where the `(a -> a -> a)` is called when there's a shared attribute.

I agree that the word `intersect` should imply something symmetric. `lib.intersectLists` does prefer the second one over the first one by inherits its order of elements, but it is at least the mathematical set intersection of the elements from both lists.

> Here's some alternate ideas:
>     * `getAttrNames`
>     * `selectAttrs`
>     * `selectAttrNames`
>     * `filterAttrsByNames`
>     * `limitAttrs`
>     * `getExistingAttrs` (current PR)
>     * `intersectAttrs` (@roberth's proposal)

Regarding these candidates, I like `selectAttrs` and `getExistingAttrs` better.
* `limitAttrs` doesn't contain information about how the limitation is applied.
* `selectAttrNames` sounds like the output would be a list of names like `builtins.attrNames`
* `filterAttrsByNames` seems good at the first sight, but it could also be interpreted as a simpler version of `filterAttrs` that takes `(name: decision)` instead of `(n: v: decision)`.

Update:
It seems that `filterAttrsByNames` is okay, as long as it is not `filterAttrsByName`.
