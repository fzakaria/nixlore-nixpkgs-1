From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] macOS support for NixOS tests
Date: Sun, 21 Jan 2024 19:33:51 +0000
Message-ID: <282401.rc1461076212@nixpkgs.nixlore.dev>
In-Reply-To: <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
References: <282401@nixpkgs.nixlore.dev> <282401.patch.724e0212b560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282401#discussion_r1461076212
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -185,10 +185,25 @@ let
> [...]
> +    # This maps each entry in lib.systems.examples to its own package set where
> +    # packages are built and run on that system.  For example,
> +    # pkgsLocal.x86_64-linux.hello will refer to the "hello" package bult for
> +    # x86_64-linux.
> +    #
> +    # This is essentially the same thing as pkgsCross except for localSystem
> +    # instead of crossSystem.
> +    pkgsLocal =

"Local" isn't really an appropriate term for cross compilation, unfortunately (and we should get rid of it). It is only appropriate in the context of remote builds, but those are not _handled_ by Nixpkgs. Alternatively, "local" may be applicable in the context of a single derivation, but that's also not our context here.

`pkgsStraight` or `pkgsNative` may be better names.

@Ericson2314 any ideas or suggestions for how to name this package set relation?
