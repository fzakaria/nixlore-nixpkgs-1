From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Fri, 01 Dec 2023 01:34:14 +0000
Message-ID: <269356.c1835264113@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#issuecomment-1835264113
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then how about using GitHub Actions to test this instead for now?

So, there are really *two* problems with ofborg:

1. You can't run it locally
2. It's out-of-tree

Your idea solves the second problem, so it's definitely an improvement, but we still have the first problem.

Could we have one, single "run all the CI checks" entrypoint from githubland into nixpkgs, and then fan out to the various checks using Nix code?  Then we could add the github magic for that single entry point once and never touch it again.  As long as it's a single command it'll be locally reproducible.

I just don't want to see more and more weird YAML machinery accumulating.  We should keep all the logic in Nix, not github-YAML.
