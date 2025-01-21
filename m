From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: load structured attributes in all bash builders consistently
Date: Tue, 21 Jan 2025 16:34:25 +0000
Message-ID: <357053.c2605215855@nixpkgs.nixlore.dev>
In-Reply-To: <357053@nixpkgs.nixlore.dev>
References: <357053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357053#issuecomment-2605215855
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is:
- in this PR we changed `pkgs/stdenv/generic/default-builder.sh`
- we told `pkgs/stdenv/generic/make-derivation.nix` about it, which is the main user
- we never considered others might be using `default-builder.sh` directly as well
- the only other user is `testBuildFailure`

Once I fix that, both `tests.testers.testBuildFailure` and `tests.stdenv.outputs-no-out` pass again.

Will open a PR.
