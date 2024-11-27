From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Wed, 27 Nov 2024 20:30:51 +0000
Message-ID: <357608.rc1861215725@nixpkgs.nixlore.dev>
In-Reply-To: <357608.rc1856799595@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.rc1856799595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1861215725
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/shell-env.sh b/pkgs/development/embedded/fpga/ipbus-uhal/shell-env.sh
> @@ -0,0 +1,47 @@
> +#! @bash@/bin/sh

In Nix shells, if you want to have a Python install with certain modules configured, you'd use the `withPackages` function on `python3`: `python3.withPackages (ps: with ps; [ iphus-uhal ])` or something similar.

As for installing other tools, you should add them to `propagatedBuildInputs`.
