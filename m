From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Sun, 11 May 2025 14:41:11 +0000
Message-ID: <282798.c2869905983@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2869905983
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are packages that relied on the layout of their vendor directory, those needed a treewide update, because our changes would break that assumption.

In https://github.com/NixOS/nixpkgs/pull/387337 I have a treewide fix for packages that use `fetchCargoVendor`.
IIRC there are only 3 packages that still use `importCargoLock` that rely on the layout, I also listed them in the other PR.

Of course, out-of-tree packages making this assumption will break no matter what, but they'll just have to deal with it...

So yeah, a "treewide" (3 packages) commit is still missing from this PR (or its split off continuation).
