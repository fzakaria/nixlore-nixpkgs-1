From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build error falkon 24.02.02
Date: Sat, 20 Apr 2024 13:47:16 +0000
Message-ID: <305558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305558
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Build error

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p kdePackages.falkon

or insert in environment.systemPackages

### Expected behavior
Build success

### Result
```
-- Could NOT find Python3 (missing: Python3_INCLUDE_DIRS Python3_LIBRARIES Development Development.Module Development.Embed) 
-- PySide6Config: Using default python: .abi3
CMake Error at /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:230 (message):
  Could NOT find Python (missing: Python_EXECUTABLE Python_INCLUDE_DIRS
  Python_LIBRARIES Interpreter Development Development.Module
  Development.Embed) (Required is at least version "3")
Call Stack (most recent call first):
  /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
  /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPython/Support.cmake:3867 (find_package_handle_standard_args)
  /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPython.cmake:574 (include)
  /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/ShibokenHelpers.cmake:324 (find_package)
  /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/Shiboken6Config.abi3.cmake:44 (shiboken_find_required_python)
  /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/Shiboken6Config.cmake:5 (include)
  CMakeLists.txt:142 (find_package)


-- Configuring incomplete, errors occurred!
error: builder for '/nix/store/6gn2qpx0kiwmzxi8l5amffhn04skhv5a-falkon-24.02.2.drv' failed with exit code 1;
       last 10 log lines:
       >   /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPackageHandleStandardArgs.cmake:600 (_FPHSA_FAILURE_MESSAGE)
       >   /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPython/Support.cmake:3867 (find_package_handle_standard_args)
       >   /nix/store/0xpv46mb188z226j7cs211zmmi5xw9nj-cmake-3.29.1/share/cmake-3.29/Modules/FindPython.cmake:574 (include)
       >   /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/ShibokenHelpers.cmake:324 (find_package)
       >   /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/Shiboken6Config.abi3.cmake:44 (shiboken_find_required_python)
       >   /nix/store/whispjhna99wpqqbrdllngj3a9akc22v-shiboken6-6.7.0/lib/cmake/Shiboken6/Shiboken6Config.cmake:5 (include)
       >   CMakeLists.txt:142 (find_package)
       >
       > 
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/6gn2qpx0kiwmzxi8l5amffhn04skhv5a-falkon-24.02.2.drv'.
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05pre614637.fd16bb6d3bcc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305558
