From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] workflows/check-cherry-picks: post review comments
Date: Fri, 30 May 2025 18:25:42 +0000
Message-ID: <412068.rc2116402995@nixpkgs.nixlore.dev>
In-Reply-To: <412068.rc2116313456@nixpkgs.nixlore.dev>
References: <412068@nixpkgs.nixlore.dev> <412068.rc2116313456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412068#discussion_r2116402995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/reviews.yml b/.github/workflows/reviews.yml
> @@ -0,0 +1,26 @@
> +name: "Reviews"

I intentionally kept the name of the workflow short (and have commits on a different branch to do the same for other workflows), because they are combined with the job name in the check list.

So currently, the check list would have this: `Reviews / Resolve dismissed CI reviews`.

With both your proposal, we would have: `Minimize dismissed reviews / Minimize "dismissed" CI reviews as "resolved"`.

For one, this will probably be too long and be cut short with "...". But also it's repetitive, without adding much value.

On a more general note, in that other branch (still local only), I am working towards fewer workflows with multiple jobs each. This gives a better checklist, because for example you can have `Lint / treefmt`, `Lint / nixpkgs-vet`, `Lint / parse` - instead of `Check that files are formatted / fmt-check`, `Vet nixpkgs / nixpkgs-vet` and `Check whether nix files are parseable v2 / nix-files-parseable-check`... which is a lot of noise.

I can imagine doing more stuff with reviews later - for example adding approval labels after review events... on that line of thought, the workflow should be named after the event that happens. Because I don't want to add labels on dismissal, but on review creation, so I need another reviews workflow for that event type...

... a lot of thoughts to come to the conclusion, that this should probably end up as: `Dismissed Review / Minimize as resolved`. So "Dismissed Review" is the workflow name, because it matches the event that's happening and "Minimize as resolved" is the job's name, because that's what it does, in the context of that Dismissed Review.
