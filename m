From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 13:29:04 +0000
Message-ID: <282798.c2615766630@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2615766630
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I haven't thoughly reviewed the importCargoLock part yet.

IMO the git sources should be in git/gitShaRev instead of git-gitShaRev.

And maybe when other registries become supported they should also get a registry/registryName subdir

Or is this just how cargo vendor --no-merge-sources works? Haven't checked it.

Though, we have to be careful with moving things, since some packages assume the vendor directory's structure when patching some dependencies.

So maybe, to keep breakages to a minimum, only the git stuff should get their own subdir, and the registry deps should stay in the original base directory, instead of in ./registry.
