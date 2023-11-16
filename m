From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: init at 2.200
Date: Thu, 16 Nov 2023 15:00:14 +0000
Message-ID: <264540.rc1395855266@nixpkgs.nixlore.dev>
In-Reply-To: <264540.rc1395820889@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev> <264540.rc1395820889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540#discussion_r1395855266
X-GitHub-Login: FliegendeWurst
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

Oh, thanks for linking that MR. It seems they are planning to upload artifacts to the "Gitlab registry". I'm not familiar with it, but I hope the build artifacts will be available for a long time there.

I see two options for this PR:

1. translate their build instructions into the Nix package
2. use the job artifact for now + the official tarball later

Option 2 is easier and less likely to break with future updates.
