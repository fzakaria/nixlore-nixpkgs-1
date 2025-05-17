From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 18:56:21 +0000
Message-ID: <400351.c2888538089@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888538089
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> optional for CI, separate from aliases, and be a simple interface for CLI.

We need to take CI out of the equation here. Neither the old "variants" (that's what I call pkgsXXX stuff right now), nor my new proposal are made for CI. They are about entrypoints for CLI.

The proper entrypoint for CI is the nixpkgs function and passing arguments to it.

The assumption that you can access those variants as attributes of a single nixpkgs invocation is one of the biggest flaws of this approach. So we need to get rid of that.

Thus, I think we should:
- Do the alias solution as proposed to stop those variants from being used inside nixpkgs.
- Run CI for those things differently, via specifically crafted nixpkgs-calls.
- Explore the idea of a new, CLI-friendly, composable entrypoint for nixpkgs.
