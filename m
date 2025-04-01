From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-scripts: just don't depend on Nix
Date: Tue, 01 Apr 2025 12:23:22 +0000
Message-ID: <395147.c2769184507@nixpkgs.nixlore.dev>
In-Reply-To: <395147@nixpkgs.nixlore.dev>
References: <395147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395147#issuecomment-2769184507
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

btw `fetchgit` doesn't depend on `nix-prefetch-git`-the-package, but on `nix-prefetch-git`-the-script-file.

`fetchgit` provides its own `git` and `git-lfs` to the build environment the script is run in (but not `nix`).

Personally, I feel like `nix-prefetch-git`-the-package should declare its dependencies...
But I don't care *that* much.

In any case, my other PR would still have to remove `git-lfs`...
