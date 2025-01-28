From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql80: fix darwin and LLVM 19 build
Date: Tue, 28 Jan 2025 13:15:20 +0000
Message-ID: <374591.rc1932146353@nixpkgs.nixlore.dev>
In-Reply-To: <374591.rc1932016582@nixpkgs.nixlore.dev>
References: <374591@nixpkgs.nixlore.dev> <374591.rc1932016582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374591#discussion_r1932146353
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
> @@ -77,10 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
>        libtirpc
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      cctools

> cctools, DarwinTools and I guess developer_cmds can be moved to `nativeBuildInputs` and then the changes to `postPatch` are unnecessary. it seems that `strictDeps` was enabled without considering darwin.

Tried that initially, but didn't work and led me to include it in `postPatch`:
```
[...]
mysql> CMake Error at cmake/package_name.cmake:87 (LIST):
mysql>   LIST GET given empty list
mysql> Call Stack (most recent call first):
mysql>   cmake/package_name.cmake:151 (GET_PACKAGE_FILE_NAME)
mysql>   CMakeLists.txt:868 (INCLUDE)
mysql>
mysql>
mysql> CMake Error at cmake/package_name.cmake:88 (LIST):
mysql>   LIST GET given empty list
mysql> Call Stack (most recent call first):
mysql>   cmake/package_name.cmake:151 (GET_PACKAGE_FILE_NAME)
mysql>   CMakeLists.txt:868 (INCLUDE)
mysql>
mysql>
mysql> CMake Error at cmake/package_name.cmake:90 (STRING):
mysql>   STRING sub-command REGEX, mode MATCH needs at least 5 arguments total to
mysql>   command.
mysql> Call Stack (most recent call first):
mysql>   cmake/package_name.cmake:151 (GET_PACKAGE_FILE_NAME)
mysql>   CMakeLists.txt:868 (INCLUDE)
mysql>
mysql>
mysql> -- DEFAULT_PLATFORM macos.
[...]
mysql> -- Configuring incomplete, errors occurred!
```
