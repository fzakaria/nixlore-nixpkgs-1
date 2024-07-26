From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 15:26:07 +0000
Message-ID: <318226.rc1693255078@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693255078
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

Actually, wdyt about the names in https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1692875910?

We could basically implement the logic that
- `CMAKE_PREFIX_PATH_BUILD` and `CMAKE_PREFIX_PATH` are added to `find_program`'s `paths`
- `CMAKE_PREFIX_PATH_HOST` and `CMAKE_PREFIX_PATH` are added to `find_library`'s and `find_path`'s `paths` (a big stretch, assuming that `find_path` is used to lookup host's stuff)
- setup-hooks add `pkgsBuildHost` to `CMAKE_PREFIX_PATH_BUILD` and `pkgsHost*` to `CMAKE_PREFIX_PATH_HOST`; nothing is added to `CMAKE_PREFIX_PATH`; users may set up a `shellHook = "export CMAKE_PREFIX_PATH=$CMAKE_PREFIX_PATH_BUILD:$CMAKE_PREFIX_PATH_HOST` if they wish

Examples of stuff we expect not to break:

- `find_path` for headers https://gitlab.kitware.com/cmake/cmake/-/blob/master/Modules/FindCUDAToolkit.cmake#L1012-1014
- `find_library` for host's libraries: https://gitlab.kitware.com/cmake/cmake/-/blob/master/Modules/FindCUDAToolkit.cmake#L1041-1045
- `find_program` for build platform's executables: https://gitlab.kitware.com/cmake/cmake/-/blob/master/Modules/FindCUDAToolkit.cmake#L650-655
