From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: Fix 'disallowedRequisites' error
Date: Fri, 26 Jul 2024 21:40:23 +0000
Message-ID: <330026.c2253544765@nixpkgs.nixlore.dev>
In-Reply-To: <330026@nixpkgs.nixlore.dev>
References: <330026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330026#issuecomment-2253544765
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can set `__structuredAttrs = true` and `outputChecks` unconditionally (without `disallowedRequisites` and version checks)? 🤔
I assume this *should* work as expected for recent Nix versions that support structured attributes and be no-op otherwise.

Converting `{,dis}allowed{References,Requisites}` to `outputChecks` based on the the Nix version should probably be done in mkDerivation and not on per-package basis. Or ideally shouldn't be done at all, I'm not really a fan of discarding string context in these attributes as is currently implemented since it breaks with CA derivations, hence the PR you've mentioned—and removeReferences/nukeReferences should be enough to avoid unwanted references in the derivation outputs.
