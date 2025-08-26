From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Tue, 26 Aug 2025 12:24:58 +0000
Message-ID: <406555.r3155398562@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#pullrequestreview-3155398562
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's move `release.nix: eval and build ocamlPackages` to the end, because it depends on the next commits.

Commit message of `ocamlPackages: move removed packages behinde allowAliases`, "behinde" -> "behind".

Maybe we can split commits 1, 2 and currently 4 into a separate PR to already merge? These should be more or less uncontroversial.

I'm not sure about the big swap of throw -> broken, yet. It would be great if there was something like a `mkOcamPackge` instead of `mkDerivation` everywhere, and if that logic was in a single place, not spread in every file. This would make it easier to migrate to a different pattern later / iterate on the exact solution.
