From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: Add GHC deprecation policy
Date: Wed, 21 May 2025 19:12:42 +0000
Message-ID: <409512.rc2100989963@nixpkgs.nixlore.dev>
In-Reply-To: <409512.patch.a5bbc5046bdb@nixpkgs.nixlore.dev>
References: <409512@nixpkgs.nixlore.dev> <409512.patch.a5bbc5046bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409512#discussion_r2100989963
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -161,6 +161,25 @@ completely incompatible with packages from `haskellPackages`.
> [...]
> +
> +#### Major GHC versions {#major-ghc-deprecation}
> +
> +1. We aim that the oldest included GHC version in nixpkgs is the minimum of
> +   * 2 major versions before our default ghc version (i.e. Stackage LTS). (This is basically the same policy as HLS.)
> +   * the currently recommended ghcup version
> +2. GHC versions might need to be kept longer if there are in-tree consumers of those versions. We will coordinate with the maintainers of those dependencies to find a way forward.
> +3. Deprecations will be announced in the release notes of NixOS stable releases before affecting the next release. (Potentially only tentative if removal is not sure.)

I suggest to rephrase this section as a list of "this will make a major version be kept in nixpkgs" - and then add the last point as a regular sentence. I think this makes it easier to understand for users looking at *their* GHC version to plan ahead when it will be deprecated.

Something like:

```suggestion
We keep the following GHC major versions:
1. The current Stackage LTS as the default and all later major versions.
2. The two latest major versions older than our default.
3. The currently recommended GHCup version and all later major versions.

Older GHC versions might be kept longer, if there are in-tree consumers. We will coordinate with the maintainers of those dependencies to find a way forward.

Deprecations will be announced in the Nixpkgs release notes.
```

We do have specific Nixpkgs release notes, so that's the right place to put the deprecations. If we decide to do that tentatively, we can just mention that in those notes.
