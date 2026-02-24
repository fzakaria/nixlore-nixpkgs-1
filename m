From: "JyJyJcr" <JyJyJcr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-wrapper: cannot treat non-ASCII path correctly with locale env `LC_ALL=C`
Date: Tue, 24 Feb 2026 12:20:51 +0000
Message-ID: <419771.c3951374741@nixpkgs.nixlore.dev>
In-Reply-To: <419771@nixpkgs.nixlore.dev>
References: <419771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419771#issuecomment-3951374741
X-GitHub-Login: JyJyJcr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is a duplicate of [#226034](https://github.com/NixOS/nixpkgs/issues/226034). Both are caused by the incompatibility between Bash’s `printf %q` escape rules and the escape rules used in compiler response files, and the problem has not yet been resolved.

PR [#226166](https://github.com/NixOS/nixpkgs/pull/226166) attempts to address this, but it does not correctly handle escaping of whitespace.

As a temporary workaround, setting the environment variables disables response files.

```sh
NIX_CC_USE_RESPONSE_FILE=0 NIX_LD_USE_RESPONSE_FILE=0 [command line]
```
