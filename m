From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] uhd: 4.6.0.0 -> 4.7.0.0
Date: Mon, 18 Nov 2024 10:20:03 +0000
Message-ID: <349079.c2482581875@nixpkgs.nixlore.dev>
In-Reply-To: <349079@nixpkgs.nixlore.dev>
References: <349079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349079#issuecomment-2482581875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it also means another package requiring the end‐of‐life, not‐updated‐in‐three‐years original PCRE library (https://github.com/NixOS/nixpkgs/issues/356387); Debian has already removed PCRE entirely as of last year’s stable release, and they removed SWIG 3 in 2021. I think at the very least we’d want to backport PCRE2 support from SWIG 4, but I don’t feel great about reintroducing it at all – Gforth’s modified SWIG 3 fork was bad enough but at least that’s more contained and not something other packages can depend on.

This seems like another instance of “exceptions to our normal practice of not carrying multiple old versions of packages leading to knock‐on maintenance effects throughout the tree that eventually bottoms out in keeping around something that’s EOL/a security risk” – can I ask why we package GNU Radio 3.8 at all? It seems like 3.9 was released almost four years ago and 3.8 hasn’t had an update since 2022; should we really be shipping 24.11 with it at all?

(Also, it seems like GNU Radio 3.9 just moved off SWIG entirely and our `swig` dependency for the 3.10 package is dead code…)
