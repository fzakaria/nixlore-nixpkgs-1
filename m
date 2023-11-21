From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rl-2311: Add release notes on lib
Date: Tue, 21 Nov 2023 16:55:25 +0000
Message-ID: <268871.rc1400897461@nixpkgs.nixlore.dev>
In-Reply-To: <268871.rc1400890311@nixpkgs.nixlore.dev>
References: <268871@nixpkgs.nixlore.dev> <268871.rc1400890311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268871#discussion_r1400897461
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -606,3 +601,95 @@ The module update takes care of the new config syntax and the data itself (user
> [...]
> +- `lib.systems`:
> +  [`equals`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.systems.equals)
> +
> +### Function changes {#sec-release-23.11-lib-function-changes}
> +
> +- `lib.meta.getExe pkg` now gives a warning if `pkg.meta.mainProgram` is not set,
> +  but it continues to default to the derivation name.
> +  Use `lib.meta.getExe' pkg "someBinary"` to avoid the warning and/or select a different binary.

`lib.meta.getExe` is annoying. Do we really want people to type that?
Sublibraries are cool, but everyone writes `lib.getExe`.
