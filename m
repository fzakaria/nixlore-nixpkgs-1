From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 14:25:58 +0000
Message-ID: <395147.c2769565327@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769565327
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So: we're dropping nix from the `nix-prefetch-git` script because in reality, no nixpkgs fetcher should ever use the nix part of the script.
And: this is better than the override method because we don't have to do it everywhere.
But: this will reduce the "pureness" of the package.
However: it's not that bad, since we're expected to have nix anyway.

Should the dropping of `allowGitDependencies` be part of this PR?
