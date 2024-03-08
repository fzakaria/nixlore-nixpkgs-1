From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: init at 1.9.0
Date: Fri, 08 Mar 2024 16:30:51 +0000
Message-ID: <286125.rc1517955501@nixpkgs.nixlore.dev>
In-Reply-To: <286125.rc1497293533@nixpkgs.nixlore.dev>
References: <286125@nixpkgs.nixlore.dev> <286125.rc1497293533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286125#discussion_r1517955501
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "wjakob";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-MkbdjUL9ZC/JVBCSCgNLqTObISczPhJtDKKOSa85gmA=";
> +    fetchSubmodules = true;

@phiadaarr  I'm trying to avoid the vendored `robin_map` dependency pulled in with `fetchSubmodules = true`. In [`CMakeLists.txt`](https://github.com/wjakob/nanobind/blob/55bc50a797b5578d724701c97a8b647ca3b6f2bc/CMakeLists.txt#L15) there's a configuration option `NB_USE_SUBMODULE_DEPS` which controls whether nanobind should "Use the nanobind dependencies shipped as a git submodule of this repository". If this option is turned off, then [`cmake/nanobind-config.cmake`](https://github.com/wjakob/nanobind/blob/55bc50a797b5578d724701c97a8b647ca3b6f2bc/cmake/nanobind-config.cmake#L206-L219) searches for `robin_map` with `find_dependency(tsl-robin-map)`.

```cmake
# If nanobind was installed without submodule dependencies, then the
# dependencies directory won't exist and we need to find them.
# However, if the directory _does_ exist, then the user is free to choose
# whether nanobind uses them (based on `NB_USE_SUBMODULE_DEPS`), with a
# preference to choose them if `NB_USE_SUBMODULE_DEPS` is not defined
if (NOT IS_DIRECTORY ${NB_DIR}/ext/robin_map/include OR
    (DEFINED NB_USE_SUBMODULE_DEPS AND NOT NB_USE_SUBMODULE_DEPS))
  include(CMakeFindDependencyMacro)
  find_dependency(tsl-robin-map)
  target_link_libraries(${TARGET_NAME} PRIVATE tsl::robin_map)
else()
  target_include_directories(${TARGET_NAME} PRIVATE
    ${NB_DIR}/ext/robin_map/include)
endif()
```

That's why I'm confused why just adding `robin-map` to `buildInputs` and `"-DNB_USE_SUBMODULE_DEPS=OFF"` to `cmakeFlags` doesn't just work. The compilation succeeds but when I try to build [pypcode](https://discourse.nixos.org/t/cmake-3-27-8-nix-support-setup-hook-line-126-cmake-command-not-found/39053/2) e.g. against nanobind I get header not found errors. I'm not sure how one is supposed to feed dependencies to CMake otherwise.

Of course this discussion is mostly theoretical as one can just put `robin_map` where nanobind expects the submodule to avoid the CMake machinery which works and also avoids the vendored dependency.

```nix
  preConfigure = ''
    mkdir -p ext/robin_map
    cp -r ${robin-map}/include -t ext/robin_map
  '';
```

I asked the question in case there was something simple I was missing as I'm new to CMake. But concretely, with respect to the PR, is there a reason you didn't want to avoid the vendored dependency with the above snippet?
