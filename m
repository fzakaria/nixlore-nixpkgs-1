From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: re-enable tests for many packages
Date: Mon, 23 Jun 2025 09:46:49 +0000
Message-ID: <384127.c2995722371@nixpkgs.nixlore.dev>
In-Reply-To: <384127@nixpkgs.nixlore.dev>
References: <384127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384127#issuecomment-2995722371
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll just disable this test case (specifically) again. Looks like a bug in the `exprParser` w.r.t. whitespace handling. The parser doesn't seem that important in the first place.

Also, it seems to me that this `dontCheck` shouldn't have been removed in the first place with the reasoning given in this PR (removing those overrides that give no explanation/upstream issue). I've also noticed in practice that it is difficult making the connection to this change again when running into these types of failures, so I more often than not just restart them instead of remembering that I should probably re-insert a `dontCheck`…
