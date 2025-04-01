From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 14:34:59 +0000
Message-ID: <395147.c2769593496@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769593496
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So: we're dropping nix from the nix-prefetch-git script because in reality, no nixpkgs fetcher should ever use the nix part of the script.

Yes.

> And: this is better than the override method because we don't have to do it everywhere.

Also yes.

> But: this will reduce the "pureness" of the package.

I guess so, but ideally the next step would be to split it into two scripts, one that depends on just git (and maybe git-lfs) and another that also depends on Nix. It's not trivial with the way the script is written though, so I feel like we can start here.

> However: it's not that bad, since we're expected to have nix anyway.

For the running it out of nix case, yes.

> Should the dropping of `allowGitDependencies` be part of this PR?

I don't really see why not?
