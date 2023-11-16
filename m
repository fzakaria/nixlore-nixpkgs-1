From: "adtya" <adtya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: init at 2.200
Date: Thu, 16 Nov 2023 14:55:10 +0000
Message-ID: <264540.rc1395847411@nixpkgs.nixlore.dev>
In-Reply-To: <264540.rc1395820889@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev> <264540.rc1395820889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540#discussion_r1395847411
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

would it be better to switch to building from source? 

upstream seems to be working on improving their CI: https://gitlab.com/smc/fonts/manjari/-/merge_requests/15
not sure if this will change the artifact url in the future
