From: "tschai-yim" <tschai-yim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qt6 syncthingtray on GNOME is broken
Date: Tue, 12 Mar 2024 15:40:22 +0000
Message-ID: <295345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295345
X-GitHub-Login: tschai-yim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`syncthingtray` now uses Qt6 which fails to find the system tray when using the `qgnomeplatform` platform theme plugin (`qt.platformTheme = "gnome"` in home manager). It instead shows the popup seen below and then exits.

`qgnomeplatform` is unmaintained was superseded by [qadwaitadecorations](https://github.com/FedoraQt/QAdwaitaDecorations). For home manager, a fix (https://github.com/nix-community/home-manager/pull/5156) is underway.

The entire log is:
```log
Info: Single instance application ID: Syncthing Tray-Martchus-1000
QFont::fromString: Invalid description '(empty)'
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "stateChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMState
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "connectivityChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMConnectivityState
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "deviceTypeChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMDeviceType
qt.dbus.integration: Could not connect "org.freedesktop.NetworkManager" to "meteredChanged" : Type not registered with QtDBus in parameter list: QNetworkManagerInterface::NMMetered
```
Previously mentioned [here](https://github.com/NixOS/nixpkgs/pull/294935#issuecomment-1988428888)

### Steps To Reproduce

Make Qt use `qgnomeplatform` in a GNOME environment and start `syncthingtray`.

### Expected behavior
It should start as a system icon and not throw any errors.

### Screenshots
#### Broken Qt6 version
Popup before exiting with code `1`:
![image](https://github.com/NixOS/nixpkgs/assets/89387771/ac9c1686-c8a7-402f-ab82-2182209d157f)
#### Half broken Qt6 version before breaking commit
![image](https://github.com/NixOS/nixpkgs/assets/89387771/126187ed-127b-4471-8318-d953b1ceefc4)
![image](https://github.com/NixOS/nixpkgs/assets/89387771/dc963ab6-a277-4da3-90e5-c287feb88c8a)
The popup above is at the completely different end of the screen. Is an unrelated issue to do with Wayland.
#### Working Qt5 version before breaking commit (which removes it)
![image](https://github.com/NixOS/nixpkgs/assets/89387771/d0480a52-f8c7-4042-a904-de2a9a0f7b16)
![image](https://github.com/NixOS/nixpkgs/assets/89387771/c6c47bf9-9308-4954-9305-369f738e860a)

### Additional context

#### Code
The relevant piece of code causing this popup can be found [here](https://github.com/Martchus/syncthingtray/blob/a16a343639f6e87610c837e682af26fbcc8dd8ab/tray/application/main.cpp#L97).
Seems Qt deems the system tray as not available.

#### Commits
[This commit](https://github.com/NixOS/nixpkgs/commit/3deaab7643f89048f2ac8e2382dcdb5e04f1bb87) completely breaks the Qt6 version. Before this `syncthingtray-qt6` does startup but has a pixilated icon and doesn't use the GNOME context menu popup but instead starts its own context menu.
Qt5 worked perfectly up until the commit above where it was removed.

#### Loaded plugins

Logs were gathered using `QT_DEBUG_PLUGINS=1`.

The Qt5 version at commit 60a7f5155487f122c7674dbdc2911e5d48c12907 (right before the breaking commit) loads:
```log
adwaita-qt-1.4.2/lib/qt-5.15.12/plugins/styles/adwaita.so 
libXcursor-1.2.1/lib/libXcursor
qgnomeplatform-0.8.4/lib/qt-5.15.12/plugins/platformthemes/libqgnomeplatformtheme.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/bearer/libqconnmanbearer.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/bearer/libqgenericbearer.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/bearer/libqnmbearer.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/imageformats/libqgif.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/imageformats/libqico.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/imageformats/libqjpeg.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platforms/libqxcb.so 
qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/xcbglintegrations/libqxcb-glx-integration.so 
qtsvg-5.15.12-bin/lib/qt-5.15.12/plugins/iconengines/libqsvgicon.so 
qtsvg-5.15.12-bin/lib/qt-5.15.12/plugins/imageformats/libqsvg.so 
qtwebengine-5.15.16-bin/lib/qt-5.15.12/plugins/imageformats/libqpdf.so
```
The Qt6 version on the same commit loads the following:
```log
adwaita-qt-1.4.2/lib/qt-6/plugins/styles/adwaita.so
qgnomeplatform-0.8.4/lib/qt-6/plugins/platformthemes/libqgnomeplatformtheme.so
qtbase-6.6.2/lib/qt-6/plugins/imageformats/libqgif.so
qtbase-6.6.2/lib/qt-6/plugins/imageformats/libqico.so
qtbase-6.6.2/lib/qt-6/plugins/imageformats/libqjpeg.so
qtbase-6.6.2/lib/qt-6/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so
qtbase-6.6.2/lib/qt-6/plugins/platforms/libqxcb.so
qtbase-6.6.2/lib/qt-6/plugins/tls/libqcertonlybackend.so
qtbase-6.6.2/lib/qt-6/plugins/tls/libqopensslbackend.so
qtbase-6.6.2/lib/qt-6/plugins/xcbglintegrations/libqxcb-glx-integration.so
qtsvg-6.6.2/lib/qt-6/plugins/iconengines/libqsvgicon.so
qtsvg-6.6.2/lib/qt-6/plugins/imageformats/libqsvg.so
qtwebengine-6.6.2/lib/qt-6/plugins/imageformats/libqpdf.so
```
The Qt6 version after the breaking commit and the latest fixes (commit a907ea8faae92334d849f4793c2c6c4edaff9006) loads:
```log
adwaita-qt-1.4.2/lib/qt-6/plugins/styles/adwaita.so
qgnomeplatform-0.8.4/lib/qt-6/plugins/platformthemes/libqgnomeplatformtheme.so
qgnomeplatform-0.8.4/lib/qt-6/plugins/wayland-decoration-client/libqgnomeplatformdecoration.so
qtbase-6.6.2/lib/qt-6/plugins/networkinformation/libqglib.so
qtbase-6.6.2/lib/qt-6/plugins/networkinformation/libqnetworkmanager.so
qtbase-6.6.2/lib/qt-6/plugins/platforminputcontexts/libcomposeplatforminputcontextplugin.so
qtwayland-6.6.2/lib/qt-6/plugins/platforms/libqwayland-generic.so
qtwayland-6.6.2/lib/qt-6/plugins/wayland-graphics-integration-client/libqt-plugin-wayland-egl.so
qtwayland-6.6.2/lib/qt-6/plugins/wayland-shell-integration/libxdg-shell.so
```
### Notify maintainers

@doronbehar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240309.3030f18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/8kvxlrdqajjq8q8rm1vj8ksv8d64xxsf-nra828scc8qs92b9pxra5csqzffb6hpl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295345
