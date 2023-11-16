From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: init at 2.200
Date: Thu, 16 Nov 2023 17:33:48 +0000
Message-ID: <264540.rc1396100413@nixpkgs.nixlore.dev>
In-Reply-To: <264540.rc1395820889@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev> <264540.rc1395820889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540#discussion_r1396100413
X-GitHub-Login: adtya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/smc-manjari/default.nix b/pkgs/data/fonts/smc-manjari/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenvNoCC, fetchurl, truetype ? false }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "smc-manjari";
> +  version = "2.200";
> +
> +  src = fetchurl {
> +    url = "https://gitlab.com/api/v4/projects/490109/jobs/artifacts/Version${version}/raw/build/manjari-Version${version}.tar.gz?job=build-tag";

#264555 is also a font from the same org. both of these have similar build process. They both have a Makefile that can build the font files and only depends on one python dependency for it.

In that one, I am building it from the source because the job artifacts for the latest version was not available
