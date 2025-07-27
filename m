From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.pgvector
Date: Sun, 27 Jul 2025 04:36:38 +0000
Message-ID: <425285.c3123897528@nixpkgs.nixlore.dev>
In-Reply-To: <425285@nixpkgs.nixlore.dev>
References: <425285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425285#issuecomment-3123897528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for documenting this! Ran into a similar snag when trying to run pgvector in a hybrid semantic engine setup (we use it extensively for reasoning layers).

Eventually we wrapped `pgvector` usage in a semantic OS abstraction layer so even if underlying vector stack breaks (due to build chain or runtime mismatch), we can still run logical reasoning via TXT directives or fallback chunks.

Not a fix, but if anyone’s curious how this might look in a different stack:
https://github.com/onestardao/WFGY

Would love to follow how this gets patched up on the Nix side — feel free to ping if I can help test across setups!
