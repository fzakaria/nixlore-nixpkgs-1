From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix tests for OpenSSL 3.2
Date: Sun, 22 Sep 2024 11:25:44 +0000
Message-ID: <343683.r2320827467@nixpkgs.nixlore.dev>
In-Reply-To: <343683@nixpkgs.nixlore.dev>
References: <343683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343683#pullrequestreview-2320827467
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Looks good in principle. A few nits:

1. I’d prefer if we could be consistent about using `?full_index=1` at the end of GitHub patch URLs going forward, because the patches without it [are not stable](https://github.com/NixOS/nixpkgs/issues/257446) for large repositories like Node.js.

2. Similarly, the commit from the unmerged PR may be garbage collected by GitHub in future if it is rebased to address review comments. It would be better for us to vendor the patch in the repository now, since it’s small.

3. It seems like all versions use the same set of patches, so would it be better to put them in `nodejs.nix` instead? (Edit: I guess there’s no deduplication of these currently, so it can probably wait for @tie’s refactor.)
