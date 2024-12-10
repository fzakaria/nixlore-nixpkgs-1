From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 10:52:16 +0000
Message-ID: <362772.rc1877867243@nixpkgs.nixlore.dev>
In-Reply-To: <362772.rc1877298908@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.rc1877298908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877867243
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -127,15 +123,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  passthru.updateScript = unstableGitUpdater {
> -    tagFormat = "v.*";
> -    tagPrefix = "v.";
> +  passthru = {
> +    tests.openorbis-example = nixosTests.shadps4;
> +    updateScript = unstableGitUpdater {
> +      tagFormat = "v.*";
> +      tagPrefix = "v.";

https://github.com/NixOS/nixpkgs/blob/a22cbab59462ff5e754db0c7691aa5ed4eb7183e/pkgs/common-updater/unstable-updater.nix#L18-L20

- `tagFormat` because upstream has tags that we must ignore: `Pre-release-shadPS4-<YYYY-MM-DD>-<commit-rev>`
- `tagPrefix` to strip the static `v.` part from the tag
- If getting a reasonable version identifier from the tag was more tricky, `tagConverter` instead of `tagPrefix`
https://github.com/NixOS/nixpkgs/blob/a22cbab59462ff5e754db0c7691aa5ed4eb7183e/pkgs/by-name/ch/chirp/package.nix#L69-L71
