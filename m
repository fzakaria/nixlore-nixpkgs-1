From: "bitbloxhub" <bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: document appimageTools.wrapAppImage
Date: Mon, 27 Jul 2026 18:42:00 +0000
Message-ID: <276033.c5095368563@nixpkgs.nixlore.dev>
In-Reply-To: <276033@nixpkgs.nixlore.dev>
References: <276033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276033#issuecomment-5095368563
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some questions about this I have:
- Should we standardize around `extract`+`wrapAppImage` instead of `wrapType2`, or standardize around `wrapType2`+`finalAttrs.contents` (Thanks for https://github.com/NixOS/nixpkgs/pull/498806 @uku3lig!)?
- Even if we standardize around `wrapType2`+`finalAttrs.contents`, should we use clearer names than `wrapAppImage` and `wrapType2`, such as `wrap` and `wrapContents`?
- Should we warn on uses of the old aliased APIs? Did work on that here: https://github.com/NixOS/nixpkgs/pull/546396
- Could we *unify* `wrapAppImage` and `wrapType2` and have 1 `appimageTools.wrap` function that can take either an extracted or unextracted appimage?
