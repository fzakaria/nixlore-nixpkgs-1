From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:29:52 +0000
Message-ID: <370254.rc1900991435@nixpkgs.nixlore.dev>
In-Reply-To: <370254.rc1900964635@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.rc1900964635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900991435
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pybind11-abseil/package.nix b/pkgs/by-name/py/pybind11-abseil/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeFeature "FETCHCONTENT_TRY_FIND_PACKAGE_MODE" "ALWAYS")
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL-CPP" "${abseil-cpp.src}")
> +    (lib.cmakeFeature "CMAKE_INSTALL_PYDIR" "${placeholder "out"}/${python3.sitePackages}")
> +  ];
> +

If it is a simple updateScript, r-ryantm will update without it.
