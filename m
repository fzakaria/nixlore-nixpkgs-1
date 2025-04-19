From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Sat, 19 Apr 2025 19:36:45 +0000
Message-ID: <306767.rc2051565343@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc2051564489@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc2051564489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2051565343
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  romID ? "ntsc-final",
> +
> +  lib,
> +
> +  fetchFromGitHub,
> +  stdenv,
> +
> +  SDL2,

`perfect_dark` depends on SDL.

```console
CMake Error at /nix/store/ciiwq1ymzac9m5azhf4higkynmy3f8f7-cmake-3.31.5/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:233 (message):
  Could NOT find SDL2 (missing: SDL2_LIBRARY SDL2_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/ciiwq1ymzac9m5azhf4higkynmy3f8f7-cmake-3.31.5/share/cmake-3.31/Modules/FindPackageHandleStandardArgs.cmake:603 (_FPHSA_FAILURE_MESSAGE)
  cmake/FindSDL2.cmake:171 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:212 (find_package)


-- Configuring incomplete, errors occurred!
```
