From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sun, 16 Mar 2025 11:37:18 +0000
Message-ID: <355847.c2727348475@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2727348475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Like in [#386098](https://github.com/NixOS/nixpkgs/pull/386098), workflow run (https://github.com/NixOS/nixpkgs/actions/runs/13605481225/job/38036587122, requesting maintainers reviews silently fails.

That's because the [comparison script](https://github.com/NixOS/nixpkgs/blob/2a9b93cff7bab4775e94acbcb665e1a29ce70d97/ci/eval/compare/maintainers.nix#L51-L72) tries to match "changed files" with derivations. But in your case, all the relevant attributes point to `.../android-studio/common.nix` and the PR only touched `../android-studio/default.nix`.

But also note this:

https://github.com/NixOS/nixpkgs/blob/2a9b93cff7bab4775e94acbcb665e1a29ce70d97/ci/eval/compare/maintainers.nix#L62-L71

So it seems you should be able to use `meta.position` to enable maintainer pings for `android-studio` version updates.
