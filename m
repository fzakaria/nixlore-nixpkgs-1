From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphhopper: init at 10.2
Date: Sun, 30 Mar 2025 22:39:01 +0000
Message-ID: <394116.rc2020271466@nixpkgs.nixlore.dev>
In-Reply-To: <394116.rc2020068826@nixpkgs.nixlore.dev>
References: <394116@nixpkgs.nixlore.dev> <394116.rc2020068826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394116#discussion_r2020271466
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphhopper/package.nix b/pkgs/by-name/gr/graphhopper/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  src = fetchFromGitHub {
> +    owner = "graphhopper";
> +    repo = "graphhopper";
> +    rev = "d8a531a963ce874276af4aa6a4a1f4383ea9b3fa";

Hi, I had no idea that the `tag` field of `fetchFromGithub` was a thing, thanks.

However instead of just one version I elected to use a struct containing the major, patch and mapsBundle versions instead as graphhopper does not seem to update the semver field in their `pom.xml` on tag releases - i.e compling patch `10.2` produces `graphhopper-web-10.0-SNAPSHOT.jar`.
