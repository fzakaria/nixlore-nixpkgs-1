From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prismlauncher: LWJGL fails to locate libGL.so
Date: Tue, 14 Nov 2023 14:40:03 +0000
Message-ID: <267463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267463
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Prismlauncher/Minecraft seems to be slightly broken since a month, since updating today I get the following error when starting a 1.20.2 minecraft instance. This seems to be related to prismlauncher, since running a previous version via `nix run github:NixOS/nixpkgs/5e4c2ada4fcd54b99d56d7bd62f384511a7e2593#prismlauncher` on the same system works perfectly.

For some reason, the newer version fails to locate `libGL.so.1` when starting an instance, so probably something unexpected about the build inputs changed between versions.

Launcher log:
```
[...]
     5.886 D | Component list save performed now for "Vanilla"
     5.904 D | Loading components
     5.904 D | Index is already loaded
     5.904 D | Component list save is scheduled for "Vanilla"
     5.904 D | Resolving dependencies
     5.905 D | "Req: net.fabricmc.intermediary" Is met.
     5.905 D | "Req: net.minecraft == 1.20.2" Is met.
     5.905 D | "Req: org.lwjgl3" Is met.
     5.905 D | Component list update/resolve task succeeded for "Vanilla"
     5.905 D | "Vanilla" : downloading libraries
     5.905 D | Applying "org.lwjgl3" GOOD
     5.905 D | Applying "net.minecraft" GOOD
     5.905 D | Applying "net.fabricmc.intermediary" GOOD
     5.905 D | Applying "net.fabricmc.fabric-loader" GOOD
     5.908 D | Asset index SHA1: "682d40601076a696477736377a2ed4677722d6a2"
     5.908 D | "Vanilla" : Starting asset index download
     5.914 D | Setting up api download
     6.108 D | "Vanilla" : Finished asset index download
sh: line 1: lspci: command not found
     6.290 D | reconstructAssets "assets" "assets/indexes" "assets/objects" "assets/virtual" "assets/virtual/8"
     6.299 W | Entry "" could not be stripped from variable "LD_LIBRARY_PATH"
     6.299 D | Env: stripped "LD_LIBRARY_PATH" "/run/opengl-driver/lib:/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib:/nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1/lib:/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib:/nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5/lib:/nix/store/h49dmaqwynix9d971m3bfi3k7q3nvrxr-libpulseaudio-16.1/lib:/nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0/lib:/nix/store/0069vmjinsgrshmr8avicxgnchpxy97y-glfw-3.3.8/lib:/nix/store/9jp70xk31vv3lnmxyzsxhga9snskk80j-openal-soft-1.23.1/lib:/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib:/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/kwv8nmaxf2pr6c6n55dgzh28wgh7dkfy-gamemode-1.7-lib/lib:/nix/store/116inzbzkaniihhf8vgqdkybfs4c1iib-flite-2.2/lib:/nix/store/rrarp3qx2rk4asn8vv7bsbrf7vgw3nmn-libusb-1.0.26/lib" to "/run/opengl-driver/lib:/nix/store/b6yspa0filw7fvfabbjfpi2z5k4igv1a-libX11-1.8.7/lib:/nix/store/f31xbvqyrzj72b0p0id38gxdx6adh5a4-libXext-1.3.5/lib:/nix/store/ncx0rw8c2b8bvbxfqnsvs70vqw35a28k-libXcursor-1.2.1/lib:/nix/store/yv4h6cbrk55019lmzvb96xrn3cm56vbm-libXrandr-1.5.3/lib:/nix/store/jgzyvki60s5wlindfrv7a8w4qckc5n1c-libXxf86vm-1.1.5/lib:/nix/store/h49dmaqwynix9d971m3bfi3k7q3nvrxr-libpulseaudio-16.1/lib:/nix/store/hfdqivgjr86fimxs44khhr7ai2kqk893-libGL-1.6.0/lib:/nix/store/0069vmjinsgrshmr8avicxgnchpxy97y-glfw-3.3.8/lib:/nix/store/9jp70xk31vv3lnmxyzsxhga9snskk80j-openal-soft-1.23.1/lib:/nix/store/9fy9zzhf613xp0c3jsjxbjq6yp8afrsv-gcc-12.3.0-lib/lib:/nix/store/vapnrxrw3b21c7ji61bmnbzl2cj1vl96-systemd-254.3/lib:/nix/store/kwv8nmaxf2pr6c6n55dgzh28wgh7dkfy-gamemode-1.7-lib/lib:/nix/store/116inzbzkaniihhf8vgqdkybfs4c1iib-flite-2.2/lib:/nix/store/rrarp3qx2rk4asn8vv7bsbrf7vgw3nmn-libusb-1.0.26/lib"
     6.299 W | Entry "" could not be stripped from variable "QT_PLUGIN_PATH"
     6.299 D | Env: stripped "QT_PLUGIN_PATH" "/nix/store/kvxkz08yihcy2956vsl7hhn9ihqx5s9w-qtwayland-6.6.0/lib/qt-6/plugins:/nix/store/kw3d8v5392pw3wc10ifszi850lawzc7m-qtdeclarative-6.6.0/lib/qt-6/plugins:/nix/store/523iki0baix1chllxpb9q27w79vv9aab-qtsvg-6.6.0/lib/qt-6/plugins:/nix/store/0hb20vrnjnnlssa030kxqwbnjr6kr4jh-qtbase-6.6.0/lib/qt-6/plugins" to "/nix/store/kvxkz08yihcy2956vsl7hhn9ihqx5s9w-qtwayland-6.6.0/lib/qt-6/plugins:/nix/store/kw3d8v5392pw3wc10ifszi850lawzc7m-qtdeclarative-6.6.0/lib/qt-6/plugins:/nix/store/523iki0baix1chllxpb9q27w79vv9aab-qtsvg-6.6.0/lib/qt-6/plugins:/nix/store/0hb20vrnjnnlssa030kxqwbnjr6kr4jh-qtbase-6.6.0/lib/qt-6/plugins"
     6.299 D | "-Xms2048m -Xmx8192m -Duser.language=en -Djava.library.path=/home/myuser/.local/share/PrismLauncher/instances/Vanilla/natives -cp /nix/store/j019bb4f3c0zzla9gbzsi5x03119ck90-prismlauncher-unwrapped-8.0/share/PrismLauncher/NewLaunch.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-glfw-natives-linux/3.3.2/lwjgl-glfw-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-glfw/3.3.2/lwjgl-glfw-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-jemalloc-natives-linux/3.3.2/lwjgl-jemalloc-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-jemalloc/3.3.2/lwjgl-jemalloc-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-natives-linux/3.3.2/lwjgl-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-openal-natives-linux/3.3.2/lwjgl-openal-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-openal/3.3.2/lwjgl-openal-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-opengl-natives-linux/3.3.2/lwjgl-opengl-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-opengl/3.3.2/lwjgl-opengl-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-stb-natives-linux/3.3.2/lwjgl-stb-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-stb/3.3.2/lwjgl-stb-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-tinyfd-natives-linux/3.3.2/lwjgl-tinyfd-natives-linux-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl-tinyfd/3.3.2/lwjgl-tinyfd-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/lwjgl/lwjgl/3.3.2/lwjgl-3.3.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/github/oshi/oshi-core/6.4.5/oshi-core-6.4.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/google/code/gson/gson/2.10.1/gson-2.10.1.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/google/guava/failureaccess/1.0.1/failureaccess-1.0.1.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/google/guava/guava/32.1.2-jre/guava-32.1.2-jre.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/ibm/icu/icu4j/73.2/icu4j-73.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/authlib/5.0.47/authlib-5.0.47.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/blocklist/1.0.10/blocklist-1.0.10.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/brigadier/1.1.8/brigadier-1.1.8.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/datafixerupper/6.0.8/datafixerupper-6.0.8.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/logging/1.1.1/logging-1.1.1.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/patchy/2.2.10/patchy-2.2.10.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/text2speech/1.17.9/text2speech-1.17.9.jar:/home/myuser/.local/share/PrismLauncher/libraries/commons-codec/commons-codec/1.16.0/commons-codec-1.16.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/commons-io/commons-io/2.13.0/commons-io-2.13.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/commons-logging/commons-logging/1.2/commons-logging-1.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-buffer/4.1.97.Final/netty-buffer-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-codec/4.1.97.Final/netty-codec-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-common/4.1.97.Final/netty-common-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-handler/4.1.97.Final/netty-handler-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-resolver/4.1.97.Final/netty-resolver-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-transport-classes-epoll/4.1.97.Final/netty-transport-classes-epoll-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-transport-native-epoll/4.1.97.Final/netty-transport-native-epoll-4.1.97.Final-linux-aarch_64.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-transport-native-epoll/4.1.97.Final/netty-transport-native-epoll-4.1.97.Final-linux-x86_64.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-transport-native-unix-common/4.1.97.Final/netty-transport-native-unix-common-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/io/netty/netty-transport/4.1.97.Final/netty-transport-4.1.97.Final.jar:/home/myuser/.local/share/PrismLauncher/libraries/it/unimi/dsi/fastutil/8.5.12/fastutil-8.5.12.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/java/dev/jna/jna-platform/5.13.0/jna-platform-5.13.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/java/dev/jna/jna/5.13.0/jna-5.13.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/sf/jopt-simple/jopt-simple/5.0.4/jopt-simple-5.0.4.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/commons/commons-compress/1.22/commons-compress-1.22.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/commons/commons-lang3/3.13.0/commons-lang3-3.13.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/httpcomponents/httpclient/4.5.13/httpclient-4.5.13.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/httpcomponents/httpcore/4.4.16/httpcore-4.4.16.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/logging/log4j/log4j-api/2.19.0/log4j-api-2.19.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/logging/log4j/log4j-core/2.19.0/log4j-core-2.19.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/apache/logging/log4j/log4j-slf4j2-impl/2.19.0/log4j-slf4j2-impl-2.19.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/joml/joml/1.10.5/joml-1.10.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/slf4j/slf4j-api/2.0.7/slf4j-api-2.0.7.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/intermediary/1.20.2/intermediary-1.20.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/tiny-mappings-parser/0.3.0+build.17/tiny-mappings-parser-0.3.0+build.17.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/sponge-mixin/0.12.5+mixin.0.8.5/sponge-mixin-0.12.5+mixin.0.8.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/tiny-remapper/0.8.2/tiny-remapper-0.8.2.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/access-widener/2.1.0/access-widener-2.1.0.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/ow2/asm/asm/9.5/asm-9.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/ow2/asm/asm-analysis/9.5/asm-analysis-9.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/ow2/asm/asm-commons/9.5/asm-commons-9.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/ow2/asm/asm-tree/9.5/asm-tree-9.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/org/ow2/asm/asm-util/9.5/asm-util-9.5.jar:/home/myuser/.local/share/PrismLauncher/libraries/net/fabricmc/fabric-loader/0.14.22/fabric-loader-0.14.22.jar:/home/myuser/.local/share/PrismLauncher/libraries/com/mojang/minecraft/1.20.2/minecraft-1.20.2-client.jar org.prismlauncher.EntryPoint"
    11.156 D | Component list save performed now for "Vanilla"
    12.705 D | Writing account list to "accounts.json"
    12.705 D | Building JSON data structure.
    12.705 D | Building account array.
    12.705 D | Writing account list to file.
    12.729 D | Saved account list to "accounts.json"
[...]
```
Instance log:
```
Time: 2023-11-14 15:30:52
Description: Initializing game

java.lang.UnsatisfiedLinkError: Failed to locate library: libGL.so.1
	at org.lwjgl.system.Library.loadNative(Library.java:346)
	at org.lwjgl.system.Library.loadNative(Library.java:435)
	at org.lwjgl.system.Library.loadNative(Library.java:402)
	at org.lwjgl.opengl.GL.create(GL.java:101)
	at org.lwjgl.opengl.GL.<clinit>(GL.java:85)
	at com.mojang.blaze3d.platform.GLX._initGlfw(GLX.java:64)
	at com.mojang.blaze3d.systems.RenderSystem.initBackendSystem(RenderSystem.java:847)
	at net.minecraft.class_310.<init>(class_310.java:491)
	at net.minecraft.client.main.Main.main(Main.java:214)
	at net.fabricmc.loader.impl.game.minecraft.MinecraftGameProvider.launch(MinecraftGameProvider.java:468)
	at net.fabricmc.loader.impl.launch.knot.Knot.launch(Knot.java:74)
	at net.fabricmc.loader.impl.launch.knot.KnotClient.main(KnotClient.java:23)
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:87)
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:130)
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70)


A detailed walkthrough of the error, its code path and all known details is as follows:
---------------------------------------------------------------------------------------

-- Head --
Thread: Render thread
Stacktrace:
	at org.lwjgl.system.Library.loadNative(Library.java:346)
	at org.lwjgl.system.Library.loadNative(Library.java:435)
	at org.lwjgl.system.Library.loadNative(Library.java:402)
	at org.lwjgl.opengl.GL.create(GL.java:101)
	at org.lwjgl.opengl.GL.<clinit>(GL.java:85)
	at com.mojang.blaze3d.platform.GLX._initGlfw(GLX.java:64)
	at com.mojang.blaze3d.systems.RenderSystem.initBackendSystem(RenderSystem.java:847)
	at net.minecraft.class_310.<init>(class_310.java:491)

-- Initialization --
Details:
	Modules: 
Stacktrace:
	at net.minecraft.client.main.Main.main(Main.java:214)
	at org.prismlauncher.launcher.impl.StandardLauncher.launch(StandardLauncher.java:87)
	at org.prismlauncher.EntryPoint.listen(EntryPoint.java:130)
	at org.prismlauncher.EntryPoint.main(EntryPoint.java:70)

-- System Details --
Details:
	Minecraft Version: 1.20.2
	Minecraft Version ID: 1.20.2
	Operating System: Linux (amd64) version 6.5.10
	Java Version: 17.0.7, Eclipse Adoptium
	Java VM Version: OpenJDK 64-Bit Server VM (mixed mode, sharing), Eclipse Adoptium
	Memory: 1450826416 bytes (1383 MiB) / 2147483648 bytes (2048 MiB) up to 8589934592 bytes (8192 MiB)
	CPUs: 24
	Processor Vendor: AuthenticAMD
	Processor Name: AMD Ryzen 9 5900X 12-Core Processor
	Identifier: AuthenticAMD Family 25 Model 33 Stepping 0
	Microarchitecture: Zen 3
	Frequency (GHz): -0.00
	Number of physical packages: 1
	Number of physical CPUs: 12
	Number of logical CPUs: 24
	Graphics card #0 name: unknown
	Graphics card #0 vendor: unknown
	Graphics card #0 VRAM (MB): 0.00
	Graphics card #0 deviceId: unknown
	Graphics card #0 versionInfo: unknown
	Virtual memory max (MB): 48459.20
	Virtual memory used (MB): 39085.48
	Swap memory total (MB): 16384.00
	Swap memory used (MB): 0.00
	JVM Flags: 2 total; -Xms2048m -Xmx8192m
```
### Steps To Reproduce

1. start prismlauncher from a recent nixpkgs-unstable
2. start any minecraft instance

### Notify maintainers

@minion3665 @Scrumplex @getchoo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.10, NixOS, 23.11 (Tapir), 23.11.20231112.e44462d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267463
