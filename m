From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stduuid: fix cmake version
Date: Sat, 27 Apr 2024 21:45:02 +0000
Message-ID: <307320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307320
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stduuid reported the wrong version to cmake, causing
`find_package(stduuid 1.2.3)` to fail (but `find_package(stduuid 1.0)` was working which is NOT expected).
Patch is from this [PR](https://github.com/mariusbancila/stduuid/pull/79).

This will need to be updated if `stduuid` is getting maintained again one day.

```console
$ cat /nix/store/srxjm722bl6n012q0s2xx4w7scwbrv7j-stduuid-1.2.3/lib/cmake/stduuid/stduuid-config-version.cmake
# This is a basic version file for the Config-mode of find_package().
# It is used by write_basic_package_version_file() as input file for configure_file()
# to create a version-file which can be installed along a config.cmake file.
#
# The created file sets PACKAGE_VERSION_EXACT if the current version string and
# the requested version string are exactly the same and it sets
# PACKAGE_VERSION_COMPATIBLE if the current version is >= requested version.
# The variable CVF_VERSION must be set before calling configure_file().

set(PACKAGE_VERSION "1.2.3")
```

Before it was `set(PACKAGE_VERSION "1.0")`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/307320
base-commit: fe1729f6326c4356cbe7ed7b62c3b42fbdb2106a
