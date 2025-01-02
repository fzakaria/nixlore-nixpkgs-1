From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 15:01:33 +0000
Message-ID: <370254.rc1900964635@nixpkgs.nixlore.dev>
In-Reply-To: <370254.patch.e677634be534@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.patch.e677634be534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900964635
X-GitHub-Login: lucasew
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

`passthru.updateScript = gitUpdater { rev-prefix = "v"; };`
