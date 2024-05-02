From: "mailbun" <mailbun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin (Plasma 6) cannot compress files using context menu
Date: Thu, 02 May 2024 14:51:35 +0000
Message-ID: <308540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308540
X-GitHub-Login: mailbun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Dolphin has a feature to compress files from right-click menu. This feature did work on Plasma 5, but after update to Plasma 6, it started to give out an error "Failed to load a suitable plugin. Make sure any executables needed to handle the archive type are installed."

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `kdePackages.dolphin` from nixpkgs unstable
2. Try to right click a file or a folder > Compress > "Here as filename.zip"
3. Get an error
4. Try the same for "filename.tar.gz" and "Compress to..."

### Expected behavior
This feature should work instead of giving an error

### Screenshots
![Context menu > Compress](https://github.com/NixOS/nixpkgs/assets/65215026/3961ba3e-d31b-40d3-979c-5373a583ebd5)

![Error - Dolphin. Failed to load a suitable plugin. Make sure any executables needed to handle the archive type are installed. Notification, Dolphin. Job Failed, 1 file Home/check/data.zip](https://github.com/NixOS/nixpkgs/assets/65215026/4e85a209-6eb1-40bb-93d8-23b108b7dc0b)

### Additional context

I got the logs that suggest what shared libraries cause this to happen - `kerfuffle_libzip.so`, `kerfuffle_cliunarchiver.so`, `kerfuffle_cli7z.so`, `kerfuffle_libarchive.so` and others with `kerfuffle` at start.
```console
tbun@nitori ~ » dolphin
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
Info: Syncthing config loaded from "/home/tbun/.config/syncthing/config.xml"
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1687560, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x1e94460, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: "Could not load plugin from /nix/store/ws9cp1ca12k2772ffg2cy95jn5x1iap0-ark-23.08.5/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so: The plugin '/nix/store/ws9cp1ca12k2772ffg2cy95jn5x1iap0-ark-23.08.5/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so' uses incompatible Qt library. (5.15.0) [release]"
ark.kerfuffle: Could not create plugin instance "kerfuffle_libzip"
ark.kerfuffle: Failed to find a usable plugin for "/home/tbun/check/data.zip
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
Info: Syncthing config loaded from "/home/tbun/.config/syncthing/config.xml"
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
qt.gui.imageio: libpng warning: iCCP: known incorrect sRGB profile
kf.kio.workers.file: copy() QUrl("file:///home/tbun/Documents/Unitech/Operating Systems/Practice7/scripts/data.txt") to QUrl("file:///home/tbun/data.txt") mode= 420
kf.kio.core: An error occurred during write. The worker terminates now.
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x28b4c60, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x28b4c60, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x280f9f0, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x280f9f0, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x280f9f0, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
kf.coreaddons: The plugin "/run/current-system/sw/lib/qt-6/plugins/kf6/kfileitemaction/libsyncthingfileitemaction.so" explicitly states an Id in the embedded metadata, which is different from the one derived from the filename The Id field from the KPlugin object in the metadata should be removed
true
actions!!!
qt.qpa.wayland: Creating a popup with a parent, QWidgetWindow(0x1b51ba0, name="Dolphin#1Window") which does not match the current topmost grabbing popup, QWidgetWindow(0x291a370, name="DolphinContextMenuClassWindow") With some shell surface protocols, this is not allowed. The wayland QPA plugin is currently handling it by setting the parent to the topmost grabbing popup. Note, however, that this may cause positioning errors and popups closing unxpectedly. Please fix the transient parent of the popup.
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliunarchiver.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cli7z.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_cliarj.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clirar.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive_readonly.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libarchive.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: The plugin "/nix/store/khfbz3s13jl5gcj37kwh94m5vr29vmmf-system-path/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_clizip.so" explicitly states an 'Id' in the embedded metadata. This value should be removed, the resulting pluginId will not be affected by it
kf.coreaddons: "Could not load plugin from /nix/store/ws9cp1ca12k2772ffg2cy95jn5x1iap0-ark-23.08.5/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so: The plugin '/nix/store/ws9cp1ca12k2772ffg2cy95jn5x1iap0-ark-23.08.5/lib/qt-5.15.12/plugins/kerfuffle/kerfuffle_libzip.so' uses incompatible Qt library. (5.15.0) [release]"
ark.kerfuffle: Could not create plugin instance "kerfuffle_libzip"
ark.kerfuffle: Failed to find a usable plugin for "/home/tbun/check/data.zip"
```
There are also some errors from libsyncthingfileitemaction (added by `syncthingtray` package) and mystery prints "true" "actions!!!" after that, but I believe they are unrelated, kept in log in case they are.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
tbun@nitori ~ » nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7, NixOS, 24.05 (Uakari), 24.05.20240427.58a1abd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/etc/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308540
