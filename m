From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: fix strictDeps
Date: Fri, 26 Jul 2024 15:57:01 +0000
Message-ID: <318226.rc1693291660@nixpkgs.nixlore.dev>
In-Reply-To: <318226.rc1689000052@nixpkgs.nixlore.dev>
References: <318226@nixpkgs.nixlore.dev> <318226.rc1689000052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318226#discussion_r1693291660
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

Didn't find any issues about CMAKE_PREFIX_PATH and cross upstream, we _must_ be reinventing the wheel.

Looking at https://cmake.org/cmake/help/book/mastering-cmake/chapter/Cross%20Compiling%20With%20CMake.html#finding-external-libraries-programs-and-other-files, they have thought about controlling `find_{path,library,program}`'s behaviour in the cross setting.

Looking at [CMAKE_FIND_ROOT_PATH](https://cmake.org/cmake/help/latest/variable/CMAKE_FIND_ROOT_PATH.html#variable:CMAKE_FIND_ROOT_PATH), the variable is also used for `find_package` lookups.

This maybe means that we can
- populate `CMAKE_FIND_ROOT_PATH` with the prefixes from `pkgsHost{Host,Target}`
- set [`CMAKE_FIND_ROOT_PATH_MODE_PROGRAM`](https://cmake.org/cmake/help/latest/variable/CMAKE_FIND_ROOT_PATH_MODE_PROGRAM.html#variable:CMAKE_FIND_ROOT_PATH_MODE_PROGRAM) to `NEVER`
- populate `CMAKE_PREFIX_PATH` with `${!output}/{lib,share}/cmake` and ~~`${!output}/bin`~~ for `pkgsBuild{Build,Host}` so that `find_package` and `find_program` work for native inputs. EDIT: `${!output}/bin` to `CMAKE_PROGRAM_PATH` instead, as you did before

EDIT: I see there have been relevant discussions in https://github.com/conan-io/conan, I'll try to read and post a summary after a break
