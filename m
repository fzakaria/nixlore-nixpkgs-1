From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Thu, 23 Nov 2023 18:21:58 +0000
Message-ID: <268871.rc1403654151@nixpkgs.nixlore.dev>
In-Reply-To: <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.patch.38664f70d146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1403654151
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -606,3 +601,98 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +  Not to be confused with `definitionsWithLocations`, which is the same but for option _definitions_.
> +- Improved error message for option declarations missing `mkOption`
> +
> +### Breaking changes and deprecations {#sec-release-23.11-lib-breaking-changes-deprecations}
> +- `lib.meta.getExe pkg` (also available as `lib.getExe`) now gives a warning if `pkg.meta.mainProgram` is not set,
> +  but it continues to default to the derivation name.
> +  Nixpkgs accepts PRs that set `meta.mainProgram` on packages where it makes sense.
> +  Use `lib.getExe' pkg "some-command"` to avoid the warning and/or select a different executable.

Changes with a proper migration path (deprecations in logs, as well as good error messages) should be demoted to a section that almost all readers can skip, or just omitted.
