From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 16:51:00 +0000
Message-ID: <282798.c2616347030@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2616347030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the name doesn't matter currently, since we only support `crates-io`.
I think in the future we should have subdirectories, like `registry/` or `registry-{hash}`.

The problem is, that there are packages that edit files inside `cargoDepsCopy` (search for them and test them out), and they will fail to build, since the crate they're trying to edit has been moved from `$cargoDepsCopy/foo-1.0.0` to `$cargoDepsCopy/registry/foo-1.0.0`

If we don't want to also fix all of these packages in this PR we may not move files inside `registry`.

I don't know if there are any derivations that try to edit a git-based dependency, but those will 100% be broken by this PR no matter what we do.
