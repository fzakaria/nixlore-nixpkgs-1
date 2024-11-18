From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Mon, 18 Nov 2024 15:05:09 +0000
Message-ID: <325630.rc1846746975@nixpkgs.nixlore.dev>
In-Reply-To: <325630.patch.b4fadb970489@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.patch.b4fadb970489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1846746975
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/itk_4_13/package.nix b/pkgs/by-name/ot/otb/itk_4_13/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    ./itk-1-fftw-all.diff
> +    ./itk-2-itktestlib-all.diff
> +    ./itk-3-remove-gcc-version-debian-medteam-all.diff
> +  ];
> +
> +  # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads
> +  cmakeFlags = [
> +    "-DBUILD_TESTING=OFF"

Could use lib.cmakeBool, but it is fine like this too.
