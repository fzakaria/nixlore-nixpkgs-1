From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Mon, 06 Oct 2025 20:28:45 +0000
Message-ID: <416436.rc2408414021@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.745166845936@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.745166845936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2408414021
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix b/pkgs/by-name/pl/plasticscm-client-core-unwrapped/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  stdenvNoCC,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "plasticscm-client-core-unwrapped";
> +  version = "11.0.16.9656";
> +
> +  src = fetchurl {
> +    url = "https://www.plasticscm.com/plasticrepo/stable/debian/amd64/plasticscm-client-core_${finalAttrs.version}_amd64.deb";

Small suggestion: you can get a much nicer tarball with a flat structure through the following URL (and friends) https://plastic-releases.s3.eu-west-2.amazonaws.com/releases/11.0.16.9546/plasticscm/linux/PlasticSCM-11.0.16.9546-linux-client-gui.tar.gz, found on [AUR](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=plasticscm-client-gui&id=6feebe4eb9226ebd731b435a982a87606087d060)
