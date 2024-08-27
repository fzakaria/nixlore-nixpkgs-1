From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: 0-unstable-2024-07-21 -> 0-unstable-2024-08-27, fix darwin
Date: Tue, 27 Aug 2024 15:38:58 +0000
Message-ID: <337288.c2312906799@nixpkgs.nixlore.dev>
In-Reply-To: <337288@nixpkgs.nixlore.dev>
References: <337288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337288#issuecomment-2312906799
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/najaeda/naja/blob/cc7df7358a078a6d8dc6e6045ac1be2b78eb6341/CMakeLists.txt#L23

> ```cmake
> set(CMAKE_INSTALL_RPATH "${CMAKE_INSTALL_PREFIX}/lib")
> ```

This is causing the cycle. The libraries in `lib` get an RPath into `out`, and `out` has the binary which needs the libraries in `lib`.

This should use `CMAKE_INSTALL_FULL_LIBDIR` now that `GNUInstallDirs` is in use. `CMAKE_INSTALL_LIBDIR` contains either the suffix to `CMAKE_INSTALL_PREFIX` where libraries should go, or an absolute path. `CMAKE_INSTALL_FULL_*DIR` turns any `CMAKE_INSTALL_*DIR` library into a guaranteed-absolute version for situations like this.
