From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Mon, 27 Nov 2023 18:26:11 +0000
Message-ID: <269586.c1828388034@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1828388034
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need to try to reuse names of `builtins`, which due to their nature cannot ever be renamed and as such sometimes have kind of bad names.

In particular `intersectAttrs` feels like it should be a symmetric operation, something like `(a -> a -> a) -> Attrs -> Attrs -> Attrs`, where the `(a -> a -> a)` is called when there's a shared attribute.

A list-based function is even less symmetrical, so I think this name fits even less.

Here's some alternate ideas:
- `getAttrNames`
- `selectAttrs`
- `selectAttrNames`
- `filterAttrsByNames`
- `limitAttrs`
- `getExistingAttrs` (current PR)
- `intersectAttrs` (@roberth's proposal)
