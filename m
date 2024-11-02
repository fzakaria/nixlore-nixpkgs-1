From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix custom hardening settings when using `__structuredAttrs = true;`
Date: Sat, 02 Nov 2024 15:22:03 +0000
Message-ID: <353142.c2453021840@nixpkgs.nixlore.dev>
In-Reply-To: <353142@nixpkgs.nixlore.dev>
References: <353142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353142#issuecomment-2453021840
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgs/build-support/cc-wrapper/fortran-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
> pkgs/build-support/cc-wrapper/setup-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}
> pkgs/build-support/bintools-wrapper/setup-hook.sh:: ${NIX_HARDENING_ENABLE="@default_hardening_flags_str@"}

We're only setting defaults here: I think it's OK to continue using strings here until we kill support for non-structuredAttrs (if that ever happens), right?

> pkgs/development/tools/misc/ltrace/default.nix:    NIX_HARDENING_ENABLE="" \

turns off hardening for checkPhase. Same as above, as long as we support strings, that's OK I think.

> pkgs/build-support/bintools-wrapper/add-hardening.sh:for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@-}; do

This is the line we're currently fixing.

> pkgs/build-support/bintools-wrapper/add-flags.sh:    NIX_HARDENING_ENABLE

Hmm, this will indeed break (I think).
Will look into it.

---

Regarding the rest: what's the suggested course of action here? These will need to be touched when structuredAttrs=true is the new default or shall we do that earlier (haven't thought about the how though).
