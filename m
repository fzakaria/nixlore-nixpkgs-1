From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openocd-rp2040: override openocd package instead
Date: Fri, 01 Dec 2023 09:44:45 +0000
Message-ID: <270827.rc1411850953@nixpkgs.nixlore.dev>
In-Reply-To: <270827.rc1411848778@nixpkgs.nixlore.dev>
References: <270827@nixpkgs.nixlore.dev> <270827.rc1411848778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270827#discussion_r1411850953
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19708,7 +19708,19 @@ with pkgs;
> [...]
> +  openocd-rp2040 = openocd.overrideAttrs (old: {
> +    pname = "openocd-rp2040";
> +    src = fetchFromGitHub {
> +      owner = "raspberrypi";
> +      repo = "openocd";
> +      rev = "4d87f6dcae77d3cbcd8ac3f7dc887adf46ffa504";
> +      hash = "sha256-bBqVoHsnNoaC2t8hqcduI8GGlO0VDMUovCB0HC+rxvc=";
> +      fetchSubmodules = false;

the openocd derivation disables the vendored libraries that use submodules and replaces them with nix versions. this works out as one of the submodule sources seems to be flakey.
