From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Sun, 10 Aug 2025 10:19:12 +0000
Message-ID: <425216.c3172526137@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3172526137
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also have jobs that aren't part of haskellPackages.

Yeah, the idea was to look these up the same way as before:

> Only look up everything else via `release-haskell.nix`.

This would make the lookup for `haskellPackages` a lot faster - and these are probably those which take the big majority of time for whatever approach we use.

Then use nix-eval-jobs or nix-env to do all the remaining lookups, which should be a lot faster if `haskellPackages` is skipped there.
