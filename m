From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] justStaticExecutables: Forbid references to GHC
Date: Mon, 27 May 2024 14:40:56 +0000
Message-ID: <304352.c2133621058@nixpkgs.nixlore.dev>
In-Reply-To: <304352@nixpkgs.nixlore.dev>
References: <304352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304352#issuecomment-2133621058
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've realized that we can't backport this anymore since this is technically a breaking change. I've moved the changelog entry to the 24.11 release notes as a result. We *could* backport a version of this which adds the new arguments to `haskellPackages.mkDerivation`, but doesn't change the behavior of `justStaticExecutables`.

I've also noticed that we haven't documented `disallowedRequisites` and `disallowedGhcReference` to the `mkDerivation` documentation in the manual, but maybe that's okay since `disallowedRequisites` is undocumented for `stdenv.mkDerivation` as well…
