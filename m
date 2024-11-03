From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.openusd: fix build
Date: Sun, 03 Nov 2024 15:02:06 +0000
Message-ID: <351902.c2453458588@nixpkgs.nixlore.dev>
In-Reply-To: <351902@nixpkgs.nixlore.dev>
References: <351902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351902#issuecomment-2453458588
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to build with:
```
openusd> -- Configuring done (4.6s)
openusd> CMake Error at /nix/store/v6zrwwq9l9zdd3bdz6mqwvasc77mjkz8-python3.11-materialx-1.39.1/lib/cmake/MaterialX/MaterialXTargets.cmake:222 (set_target_properties):
openusd>   The link interface of target "MaterialXRender" contains:
openusd>
openusd>     OpenImageIO::OpenImageIO
openusd>
openusd>   but the target was not found.  Possible reasons include:
openusd>
openusd>     * There is a typo in the target name.
openusd>     * A find_package call is missing for an IMPORTED target.
openusd>     * An ALIAS target is missing.
openusd>
openusd> Call Stack (most recent call first):
openusd>   /nix/store/v6zrwwq9l9zdd3bdz6mqwvasc77mjkz8-python3.11-materialx-1.39.1/lib/cmake/MaterialX/MaterialXConfig.cmake:36 (include)
openusd>   cmake/defaults/Packages.cmake:315 (find_package)
openusd>   CMakeLists.txt:23 (include)
openusd>
openusd>
openusd> -- Generating done (0.9s)
openusd> CMake Warning:
openusd>   Manually-specified variables were not used by the project:
openusd>
openusd>     BUILD_TESTING
openusd>     CMAKE_INSTALL_BINDIR
openusd>     CMAKE_INSTALL_DOCDIR
openusd>     CMAKE_INSTALL_INCLUDEDIR
openusd>     CMAKE_INSTALL_INFODIR
openusd>     CMAKE_INSTALL_LIBDIR
openusd>     CMAKE_INSTALL_LIBEXECDIR
openusd>     CMAKE_INSTALL_LOCALEDIR
openusd>     CMAKE_INSTALL_MANDIR
openusd>     CMAKE_INSTALL_OLDINCLUDEDIR
openusd>     CMAKE_INSTALL_SBINDIR
openusd>     CMAKE_POLICY_DEFAULT_CMP0025
openusd>     PYSIDE_BIN_DIR
openusd>
openusd>
openusd> CMake Generate step failed.  Build files cannot be regenerated correctly.
```
