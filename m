From: "ftsimas" <ftsimas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulationstation-de: 3.0.2 -> 3.1.0
Date: Mon, 09 Dec 2024 20:18:30 +0000
Message-ID: <361774.rc1876702327@nixpkgs.nixlore.dev>
In-Reply-To: <361774.rc1876210389@nixpkgs.nixlore.dev>
References: <361774@nixpkgs.nixlore.dev> <361774.rc1876210389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361774#discussion_r1876702327
X-GitHub-Login: ftsimas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
> @@ -37,36 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -
> -    # Desktop file
> -    mkdir -p $out/share/applications
> -    cp ../es-app/assets/org.es_de.frontend.desktop $out/share/applications/
> -
> -    # Icon
> -    mkdir -p $out/share/icons/hicolor/scalable/apps
> -    cp ../es-app/assets/org.es_de.frontend.svg $out/share/icons/hicolor/scalable/apps/

In ES-DE's case yes, it does happen automatically.

CMake's setup hook sets the value of the `CMAKE_INSTALL_PREFIX` flag to the package's prefix:

https://github.com/NixOS/nixpkgs/blob/472d10b75bd462bb1e94625d23f9da5f15457d24/pkgs/by-name/cm/cmake/setup-hook.sh#L40-L42

<hr>

Which is the same flag that ES-DE uses to determine its install path:

INSTALL.MD L252-262 <https://gitlab.com/es-de/emulationstation-de/-/blob/v3.1.0/INSTALL.md?ref_type=tags&plain=1#L252-262>
<blockquote>
By default ES-DE will install under /usr on Linux and /usr/local on FreeBSD although this can be changed by setting the `CMAKE_INSTALL_PREFIX` variable.

The following example will build the application for installtion under /opt:
```
cmake -DCMAKE_INSTALL_PREFIX=/opt .
```
It's important to understand that this is not only the directory used by the install script, the CMAKE_INSTALL_PREFIX variable also modifies code inside ES-DE used to locate the required program resources. So it's necessary that the install prefix corresponds to the location where the application will actually be installed.

On Linux, if you're not building a package and instead intend to install using `make install` it's recommended to set the installation prefix to /usr/local instead of /usr.
</blockquote>

<hr>

And in that path it creates a `share` subfolder where the desktop file gets installed, along with its icon:

es-app/CMakeLists.txt L291-321 <https://gitlab.com/es-de/emulationstation-de/-/blob/v3.1.0/es-app/CMakeLists.txt?ref_type=tags#L291-321>
<pre>
elseif(NOT ANDROID)
    install(TARGETS es-de RUNTIME DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
    install(TARGETS es-pdf-convert RUNTIME DESTINATION ${CMAKE_INSTALL_PREFIX}/bin)
    if(CMAKE_SYSTEM_NAME MATCHES Linux OR CMAKE_SYSTEM_NAME MATCHES FreeBSD)
        install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/es-de.6.gz
            DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man6)
    else()
        install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/es-de.6.gz
            DESTINATION ${CMAKE_INSTALL_PREFIX}/man/man6)
    endif()
    install(FILES ${CMAKE_SOURCE_DIR}/LICENSE
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de)
    install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/org.es_de.frontend.desktop
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/applications)
    install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/org.es_de.frontend.svg
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/pixmaps)
    install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/org.es_de.frontend.svg
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/icons/hicolor/scalable/apps)
    install(FILES ${CMAKE_CURRENT_SOURCE_DIR}/assets/org.es_de.frontend.appdata.xml
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/metainfo)
    install(DIRECTORY ${CMAKE_SOURCE_DIR}/licenses
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de)
    install(DIRECTORY ${CMAKE_SOURCE_DIR}/themes/linear-es-de
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de/themes)
    install(DIRECTORY ${CMAKE_SOURCE_DIR}/themes/modern-es-de
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de/themes)
    install(DIRECTORY ${CMAKE_SOURCE_DIR}/themes/slate-es-de
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de/themes)
    install(DIRECTORY ${CMAKE_SOURCE_DIR}/resources
        DESTINATION ${CMAKE_INSTALL_PREFIX}/share/es-de)
endif()
</pre>

<hr>

In conclusion, the desktop file and the icon get copied as expected.
