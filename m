From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Sun, 10 Nov 2024 21:00:55 +0000
Message-ID: <353513.c2466916164@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#issuecomment-2466916164
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hsjobeki thanks for the additional context, this makes a lot of sense.

Just as a side note: tracking renames of options and libraries boils down to the same problem we're trying to solve there. Ultimately we somehow want to make sure that a *diff* has the right semantics, e.g. "never remove an option". But all we can *typically* do is check that any given current state of the repo has the right structure. For better correctness guarantees we probably need both.

One thing that we had already discussed and found a satisfactory answer for: when we remove things, their identifiers should redirect to the release note that announces the removal and hopefully explains why.

@getpsyched then next step would be grabbing the identifiers from the option and library documentation, and filtering out those and the auto-ids for the static check. And the source based identifiers need to be somehow evaluated to derive redirects from them.

@Hsjobeki we plan to add tools to make the diffs that would fix errors that are currently only reported. In most cases the issues should be narrow enough to have simple but reliable automation.
