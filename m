From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Sun, 10 Aug 2025 13:48:50 +0000
Message-ID: <425216.c3172645990@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3172645990
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we could also try and make the conversion from boolean to empty set configurable in `release-lib.nix` (maybe tie it to `scrubJobs` or add another flag) but I can't figure out where this happens anymore.

It happens implicitly in the places that I touched with my patch in https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3167596523. I don't think hydra actually *needs* the empty set, I guess it just doesn't complain with it. And the empty set is a side-effect of the current approach in release-lib.nix, so nobody bothered to just entirely remove these.

How can I confirm there would be a problem with booleans for hydra, btw? I did test with `nix-eval-jobs`, which seemed to be happy with them. Isn't that used by hydra (now), too?
