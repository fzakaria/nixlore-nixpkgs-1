From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smc-manjari: init at 2.200
Date: Fri, 17 Nov 2023 12:33:53 +0000
Message-ID: <264540.rc1397225355@nixpkgs.nixlore.dev>
In-Reply-To: <264540.rc1395820889@nixpkgs.nixlore.dev>
References: <264540@nixpkgs.nixlore.dev> <264540.rc1395820889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264540#discussion_r1397225355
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

Ah I see. I didn't really notice the two packages were that similar. In that case I think it would be best to build it from source in both packages (i.e. copy the approach from #264555 to this PR).
