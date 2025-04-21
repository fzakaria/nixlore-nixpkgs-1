From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Mon, 21 Apr 2025 13:41:24 +0000
Message-ID: <318226.c2818433756@nixpkgs.nixlore.dev>
In-Reply-To: <318226@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#issuecomment-2818433756
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the way to approach this [is to] accumulate all dependency configuration and flags (other than *INSTALL*) in a toolchain file instead of in environment variables.

Totally agree on this overall idea. Recent cmake releases have a lot of new features to make this easier.

1. [cmake_pkg_config](https://cmake.org/cmake/help/latest/command/cmake_pkg_config.html) landed in 3.31, which allows cmake to parse `.pc` files in a way that's totally native to cmake, ie: without relying on any 3rd-party `pkg-config` binary. You can also invoke this on the command line with [cmake --find-package](https://cmake.org/cmake/help/latest/manual/cmake.1.html#run-the-find-package-tool). We need to review the environment variables being used there to make sure the defaults are cross-safe.
2. [CMake dependency providers](https://cmake.org/cmake/help/latest/command/cmake_language.html#dependency-providers) landed in 3.24. This lets you intercept `FetchContent` and `find_package` calls at configure time, fulfilling them however you'd like. We should be able to create a fixed output representing the cache (similar to `cargoHash`/`pnpmHash`/etc.) by writing a nix dependency provider. I came across [cmake-tipi-provider](https://github.com/tipi-build/cmake-tipi-provider/blob/main/tipi_provider.cmake) which gives a good idea of what it would need to look like.
3. Along the same lines, there's now the [cmake-file-api](https://cmake.org/cmake/help/latest/manual/cmake-file-api.7.html#manual:cmake-file-api(7)) which lets you discover targets in a portable way, again at configure time. We just need a hook that creates a `.cmake/api/v1/query/client-nix_cmake_hook/query.json` in cmake build directories, and then write something which can walk the result and map it to nixisms. This could let us do a bunch of interesting things: detecting all the targets, detecting test targets, detecting configuration flags, discerning between generated files and project source files for better source filtering, cheaply constructing compile_commands.json for nix derivations without requiring a build to take place, etc.
4. the whole reason that I was looking at this PR in the first place was that I was thinking about [CPS](https://cps-org.github.io/cps/overview.html) and how it could be implemented in nixpkgs. CMake is now [capable of finding packages through cps](https://www.kitware.com/navigating-cmake-dependencies-with-cps/). I'm not sure how it fits into nixpkgs today, but it's worth thinking about.

> We sought how other projects (cmake, vcpkg, connan) approach this problem but cut the search short and went for paparodeo's patch as interim solution to cross issues. I don't think we were aware of CMAKE_SYSTEM_IGNORE_PREFIX_PATH which seems relevant. A PR removing the patch, while keeping the build-host separation behave correctly, would be welcomed by all parties?

I can try to put that together -- just having trouble understanding exactly how these variables are used, and what stands to break.
