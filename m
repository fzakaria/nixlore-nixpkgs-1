From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: osl
Date: Thu, 02 Nov 2023 19:42:47 +0000
Message-ID: <262633.c1791440646@nixpkgs.nixlore.dev>
In-Reply-To: <262633@nixpkgs.nixlore.dev>
References: <262633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262633#issuecomment-1791440646
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe because the header `zlib.h`changed `#define ZLIB_VERSION "1.2.13"` to `#define ZLIB_VERSION "1.3"` ([see diff](https://github.com/madler/zlib/compare/v1.2.13...v1.3)? But if I'm reading the [`FindZLIB.cmake` file](https://github.com/Kitware/CMake/blob/1233f2d57a3f51b902e1ae691aaeb7cb7ad3d095/Modules/FindZLIB.cmake#L177) correctly, I think it should just set the version to an empty string?

Nice catch! One minor note: you are looking at `cmake`'s master branch. It seems to be already fixed there as: https://github.com/Kitware/CMake/commit/903439495033da40f798db9ec064d9b16ea672fc

We'll need that backport to `nixpkgs`.

UPDATE: or wait for `cmake-3.27.4+` to reach master. With now `cmake-3.27.7` is in `staging`.
