From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/manual-nixpkgs: build nixpkgs on staging and stable branches
Date: Fri, 30 May 2025 21:21:21 +0000
Message-ID: <412102.c2923525501@nixpkgs.nixlore.dev>
In-Reply-To: <412102@nixpkgs.nixlore.dev>
References: <412102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412102#issuecomment-2923525501
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we need to consider _why_ the docs has its own CI job, beyond the usual eval + build jobs that run for _other_ packages piked up by the eval "comparison" artifact.

This makes a lot of sense to me. If this triggers a rebuild, the rebuild needs to be tested, just like every other package. We'll need to confirm that it actually does, though. I can't see anything in the package file or the way it is referenced in all-packages, that suggests otherwise, so that seems to be OK.

However, this will not hold for the nixos-manual, which I'll want to deal with in a similar way. But afaict, the nixos manual doesn't have a nixpkgs top-level attribute, so won't show as a rebuild (?).

> Is it to prevent breakage to the core of the docs? Or is it primarily to ensure _content_ changes are valid?

And yes, I think we run a test for the docs to ensure that content changes are valid. One thing that always fails for me is the redirects stuff. So it's good to have early feedback for that, not when somebody ultimately decides to run nixpkgs-review.
