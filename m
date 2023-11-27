From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Mon, 27 Nov 2023 19:24:19 +0000
Message-ID: <269586.c1828471961@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1828471961
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we need to try to reuse names of `builtins`,

I we should lean into this: `lib` as a better replacement for `builtins` with more intuitive behavior (think `foldl'`) and backcompat with older Nix versions, but no massive changes like having an incompatible signature.


> cannot ever be renamed and as such sometimes have kind of bad names.

They are established names, and established names are hard to erase, so I see improving their behavior as a good thing.

I don't see having multiple functions doing the same thing as a good situation to have.
As pointed out in the issue, Nix itself is currently inconsistent about those two functions, but can be improved without breaking changes. `lib` only needs to polyfill the new behavior.



> In particular `intersectAttrs` feels like it should be a symmetric operation, something like `(a -> a -> a) -> Attrs -> Attrs -> Attrs`, where the `(a -> a -> a)` is called when there's a shared attribute.

This would have been good when the builtin was first added, but that could now be `intersectAttrsWith` instead.
