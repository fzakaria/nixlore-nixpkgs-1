From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.importCargoLock: allow duplicated packages with git.
Date: Mon, 27 Jan 2025 16:20:35 +0000
Message-ID: <282798.c2616240396@nixpkgs.nixlore.dev>
In-Reply-To: <282798@nixpkgs.nixlore.dev>
References: <282798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282798#issuecomment-2616240396
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The original registry structure cannot stay as it does not allow multiple packages with different git-hashes for the same version of the same package.

Sorry if I wasn't being clear: I meant the registry-based stuff only. The git based stuff should go to a different place, since that's what's clashing.

(For the record: I looked at the implementation of `cargo-vendor --no-merged-sources` and it uses `git-{hash}` and `registry-{hash}` names for its directories, where `{hash}` is some random hash calculated from the name of the source. Just mentioning this here, not recommending to do the same.)
