From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval/compare: manage the "by: package-maintainer" label
Date: Sat, 17 May 2025 21:22:04 +0000
Message-ID: <407465.c2888589262@nixpkgs.nixlore.dev>
In-Reply-To: <407465@nixpkgs.nixlore.dev>
References: <407465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407465#issuecomment-2888589262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, we also had a quite interesting failure directly after merge: https://github.com/NixOS/nixpkgs/actions/runs/15088967159/job/42415155886

```
error: cannot evaluate a function that has an argument without a value ('githubAuthorId')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.
       at /home/runner/work/nixpkgs/nixpkgs/target/ci/eval/compare/default.nix:13:3:
           12|   touchedFilesJson,
           13|   githubAuthorId,
             |   ^
           14|   byName ? false,
```

This could have only happened, when the workflow file that was used was still on the old commit without this PR - but the `mergedSha` merge commit.. did already include it. Crazy how dynamically and fast GHA computes those merge commits in the middle of jobs...

So this will not repeat.
