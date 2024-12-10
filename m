From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.4.0 -> 0.4.0-unstable-2024-12-08
Date: Tue, 10 Dec 2024 04:45:49 +0000
Message-ID: <362772.rc1877298908@nixpkgs.nixlore.dev>
In-Reply-To: <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
References: <362772@nixpkgs.nixlore.dev> <362772.patch.88d11cc667eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362772#discussion_r1877298908
X-GitHub-Login: getchoo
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

I thought this was a typo...but nope! That's so weird lol
