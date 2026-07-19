From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `finalAttrs.src.tag` breaks if `src` is overriden to use `rev`
Date: Sun, 19 Jul 2026 15:42:28 +0000
Message-ID: <367739.c5016331769@nixpkgs.nixlore.dev>
In-Reply-To: <367739@nixpkgs.nixlore.dev>
References: <367739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367739#issuecomment-5016331769
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The trickier part is the use of `finalAttrs.src.tag`. As it might become null with certain kind of overriding, one should use `lib.defaultTo finalAttrs.src.rev finalAttrs.src.tag` to fallback to `finalAttrs.src.rev` or some proper defaults.

This depends on the type of URL used in `meta.changelog`, though.

For URLs like [`https://github.com/eslint/eslint/blob/${finalAttrs.src.tag}/CHANGELOG.md`](https://github.com/eslint/eslint/blob/v10.5.0/CHANGELOG.md), your proposed code (`https://github.com/eslint/eslint/blob/${lib.defaultTo finalAttrs.src.rev finalAttrs.src.tag}/CHANGELOG.md`) would be correct, as any type of rev is valid in that URL. (I try to simply use `finalAttrs.src.rev` in this situation, though, as that is simpler and also works regardless of whether `rev` or `tag` is set.)

For URLs like [`https://github.com/eslint/eslint/releases/tag/${finalAttrs.src.tag}`](https://github.com/eslint/eslint/releases/tag/v10.5.0), your proposed code is not correct: it has to be a tag; a rev will not work.
