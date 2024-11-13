From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: run shellcheck and shfmt on shell scripts
Date: Wed, 13 Nov 2024 10:46:15 +0000
Message-ID: <353490.c2473159259@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490#issuecomment-2473159259
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`shfmt` seldom complains, which reduces the integration effort. However, it has some known limitations about variable names and assignment-like expressions (https://github.com/mvdan/sh/issues/858#issuecomment-1155078373). For example the following would fail:
*   `export {a,b}=c` (alternative: `export a=c b=c`)
*   `(($FOO = BAR))` (alternative: `(($FOO == bar))` or `((FOO = BAR))`)
*   `@SUB@=VAL`, `PREF_@SUB@_SUFF=VAL`

The `@SUB@` one is especially tricky. `pkgs/development/interpreters/python/hooks/setuptools-rust-hook.sh` is a living example of such limitation. It can be worked around using `sed 's/@\([A-Za-z0-9]*\)@/_\1_/g'` at the cost of losing the file name in the error message.
