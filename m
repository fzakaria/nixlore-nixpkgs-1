From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix build with newer versions of clang
Date: Sun, 05 Nov 2023 18:58:44 +0000
Message-ID: <262659.r1714037565@nixpkgs.nixlore.dev>
In-Reply-To: <262659@nixpkgs.nixlore.dev>
References: <262659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262659#pullrequestreview-1714037565
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

When rebased on staging-next the commit indeed fixes the crystal build.

On master the commit also builds, but, when editing the crystal derivation to use `llvmPackages_16.stdenv` (because crystal is not overridable) a segmentation fault occurs when running the built crystal compiler (this happens during the build). On master without the commit, but, changing the derivation to use LLVM 16 stdenv the segmentation fault does not happen and instead the same error as on staging-next happens.

Since staging-next will soon be merged into master and building crystal with a different stdenv is not straightforward anyway I'm going ahead with merging this.

Reviewed-by: toonn <toonn@users.noreply.github.com>
