From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Thu, 11 Dec 2025 01:37:36 +0000
Message-ID: <379637.r3565247684@nixpkgs.nixlore.dev>
In-Reply-To: <379637@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637#pullrequestreview-3565247684
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It feels like there may be a way to use the `finalAttrs` fixpoint to keep `checkPhase` and `installCheckPhase` in sync... Maybe in combination with using `phases` to exclude `checkPhase`? That way, it'd be possible to use/override `finalAttrs.checkPhase` via `overrideAttrs` (etc). That may be an alternative solution to https://github.com/NixOS/nixpkgs/pull/324124 too. That said, I think it'd only be possible as a one-way binding; a two-way binding would suffer infinite recursion.

Regardless, it feels correct that the installCheckPhase would run the {pre,post}InstallCheck hooks - so this PR SGTM in concept. The diff also looks good overall, but I've not tested anything.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
