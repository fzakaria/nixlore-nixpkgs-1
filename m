From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] gdcm: switch to new sdk pattern on darwin and fixes build
Date: Sun, 01 Dec 2024 18:45:15 +0000
Message-ID: <359669.c2510203940@nixpkgs.nixlore.dev>
In-Reply-To: <359669@nixpkgs.nixlore.dev>
References: <359669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359669#issuecomment-2510203940
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails with this:

```
-- Could NOT find LibXslt (missing: LIBXSLT_LIBRARIES LIBXSLT_INCLUDE_DIR)
CMake Warning at Utilities/doxygen/CMakeLists.txt:332 (message):
  Cannot build man page from docbook (need an XSL processor)


-- Configuring done (9.1s)
CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



CMake Error in Utilities/VTK/Applications/CMakeLists.txt:
  Imported target "VTK::RenderingOpenGL2" includes non-existent path

    "/nix/store/kv941gdcjskclv2phb141s36ah88i6sx-OpenGL-11.0/Library/Frameworks"

  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.



-- Generating done (0.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025


CMake Generate step failed.  Build files cannot be regenerated correctly.
```
