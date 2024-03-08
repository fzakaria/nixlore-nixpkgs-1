From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltatouch: init at 1.4.0
Date: Fri, 08 Mar 2024 14:17:44 +0000
Message-ID: <289642.rc1517774410@nixpkgs.nixlore.dev>
In-Reply-To: <289642.rc1517718983@nixpkgs.nixlore.dev>
References: <289642@nixpkgs.nixlore.dev> <289642.rc1517718983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289642#discussion_r1517774410
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deltatouch/package.nix b/pkgs/by-name/de/deltatouch/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    substituteInPlace deltatouch.desktop.in \
> +      --replace-fail 'Icon=assets/logo.svg' 'Icon=deltatouch'
> +
> +    # Make localisation work
> +    substituteInPlace qml/Main.qml \
> +      --replace-fail 'Component.onCompleted: {' 'Component.onCompleted: {
> +        i18n.domain = "deltatouch.lotharketterer"
> +        i18n.bindtextdomain("deltatouch.lotharketterer", "${placeholder "out"}/share/locale")'

Some Lomiri stuff does it by via a context property, which sets it via a define in C/C++ land:

https://gitlab.com/ubports/development/core/lomiri-system-settings/-/blob/e21e51a333f8f285f97953abc03b970df149fadf/src/qml/MainWindow.qml#L77
```qml
    Component.onCompleted: {
        i18n.domain = "lomiri-system-settings"
        i18n.bindtextdomain("lomiri-system-settings", i18nDirectory)
```
https://gitlab.com/ubports/development/core/lomiri-system-settings/-/blob/e21e51a333f8f285f97953abc03b970df149fadf/src/main.cpp#L86
```c++
    view.rootContext()->setContextProperty("i18nDirectory", mountPoint + I18N_DIRECTORY);
```

https://gitlab.com/ubports/development/core/lomiri-system-settings/-/blob/e21e51a333f8f285f97953abc03b970df149fadf/src/CMakeLists.txt#L3
```cmake
add_definitions(-DI18N_DIRECTORY="${CMAKE_INSTALL_PREFIX}/share/locale")
```
(This should be `CMAKE_INSTALL_FULL_LOCALEDIR`, fix has been submitted to them.)

---

Alternatively, you could turn the file into a template:
```qml
    Component.onCompleted: {
        i18n.domain = "deltatouch.lotharketterer"
        i18n.bindtextdomain("deltatouch.lotharketterer", "@CMAKE_INSTALL_FULL_LOCALEDIR@")
```
and have CMake replace the placeholder at build time:
```cmake
configure_file(${CMAKE_CURRENT_SOURCE_DIR}/Main.qml.in ${CMAKE_CURRENT_BINARY_DIR}/Main.qml @ONLY)
```

---

Either method would also require using
```cmake
include(GNUInstallDirs)
```
to have proper guarantees on `CMAKE_INSTALL_FULL_LOCALEDIR`, which also opens up further fix upstreaming for install locations from the `postPatch` script.
