From: "viscountexx" <viscountexx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quickshell: fails to launch on aarch64-linux
Date: Sat, 28 Jun 2025 14:48:06 +0000
Message-ID: <420685.c3015375910@nixpkgs.nixlore.dev>
In-Reply-To: <420685@nixpkgs.nixlore.dev>
References: <420685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420685#issuecomment-3015375910
X-GitHub-Login: viscountexx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clone the repo, `nix-shell` / `nix develop -f default.nix`, then build by running `just build`.

Looks like that works:
```
[nix-shell:~/quickshell]$ just build
cmake -GNinja -B build -DCMAKE_BUILD_TYPE=Debug -DCMAKE_EXPORT_COMPILE_COMMANDS=ON 
-- The CXX compiler identification is Clang 19.1.7
-- The C compiler identification is Clang 19.1.7
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/vp6zgsnwkqjn89lgdkizr2vpxp6zvv9m-clang-wrapper-19.1.7/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/vp6zgsnwkqjn89lgdkizr2vpxp6zvv9m-clang-wrapper-19.1.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Quickshell configuration
--   Distributor: Unset
--   Distributor provided debuginfo: OFF
--   Disable precompild headers (dev): OFF
--   Build tests (dev): OFF
--   ASAN (dev): OFF
--   Keep Frame Pointers (dev): OFF
--   Crash Handling: ON
--   Use jemalloc: ON
--   Unix Sockets: ON
--   Wayland: ON
--     Wlroots Layer-Shell: ON
--     Session Lock: ON
--     Foreign Toplevel Management: ON
--     Hyprland: ON
--       Hyprland IPC: ON
--       Hyprland Global Shortcuts: ON
--       Hyprland Focus Grabbing: ON
--       Hyprland Surface Extensions: ON
--     Screencopy: ON
--       Image Copy Capture: ON
--       Wlroots Screencopy: ON
--       Hyprland Toplevel Export: ON
--   X11: ON
--   I3/Sway: ON
--     I3/Sway IPC: ON
--   System Tray: ON
--   PipeWire: ON
--   Mpris: ON
--   Pam: ON
--   Greetd: ON
--   UPower: ON
--   Notifications: ON
CMake Warning at cmake/install-qml-module.cmake:6 (message):
  Neither INSTALL_QMLDIR nor INSTALL_QML_PREFIX is set.  QML modules will not
  be installed.
Call Stack (most recent call first):
  CMakeLists.txt:74 (include)


-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenGL: /nix/store/wmkxmphhbb0vh25585k24k8fizznv3dm-libglvnd-1.7.0/lib/libOpenGL.so
-- Found WrapOpenGL: TRUE
-- Found WrapVulkanHeaders: /nix/store/mj40gh749jp9mjxwg1nhnbfzmcmw2n1y-vulkan-headers-1.4.313.0/include
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
-- Found Wayland_Client: /nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-client.so (found version "1.23.1")
-- Found Wayland_Server: /nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-server.so (found version "1.23.1")
-- Found Wayland_Cursor: /nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-cursor.so (found version "1.23.1")
-- Found Wayland_Egl: /nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-egl.so (found version "18.1.0")
-- Found Wayland: /nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-client.so;/nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-server.so;/nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-cursor.so;/nix/store/2lrgwg48xhhprr1rndvv8c9b31a8hh66-wayland-1.23.1/lib/libwayland-egl.so (found suitable version "1.23.1", minimum required is "1.15")
-- Found WaylandScanner: /nix/store/0f1s1ync6x8x4vk6s3dd7ivxp173lrbf-wayland-scanner-1.23.1-bin/bin/wayland-scanner
-- Found PkgConfig: /nix/store/gzm371m389j42zak90jpg2bnx4cdkyh2-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for module 'breakpad'
--   Found breakpad, version 0.1
-- Checking for modules 'wayland-client;wayland-protocols'
--   Found wayland-client, version 1.23.1
--   Found wayland-protocols, version 1.44
-- Found wayland-protocols at 
-- Checking for modules 'libdrm;gbm;egl'
--   Found libdrm, version 2.4.124
--   Found gbm, version 25.0.1
--   Found egl, version 1.5
-- Found XCB_XCB: /nix/store/0n7gv2a1akshbjfld2cgdv8giz0fgm2r-libxcb-1.17.0/lib/libxcb.so (found version "1.17.0")
-- Found XCB: /nix/store/0n7gv2a1akshbjfld2cgdv8giz0fgm2r-libxcb-1.17.0/lib/libxcb.so (found version "1.17.0") found components: XCB
-- Checking for module 'libpipewire-0.3'
--   Found libpipewire-0.3, version 1.4.2
-- Checking for module 'jemalloc'
--   Found jemalloc, version 5.3.0_0
-- Configuring done (21.1s)
-- Generating done (2.9s)
-- Build files have been written to: /home/viscountexx/quickshell/build
ln -sf build/compile_commands.json compile_commands.json
cmake --build build
[181/956] Automatic QML type registration for target quickshell-wayland-layershell
Warning: wlr_layershell.hpp:96: ProxyWindowBase is used as base type but cannot be found.
[253/956] Automatic MOC for target quickshell-service-pam
AutoMoc: /home/viscountexx/quickshell/src/services/pam/qml.hpp:129:1: warning: Class PamContext implements the interface QQmlParserStatus but does not list it in Q_INTERFACES. qobject_cast to QQmlParserStatus will not work!
[286/956] Automatic MOC for target quickshell-widgets
AutoMoc: /home/viscountexx/quickshell/src/widgets/wrapper.hpp:148:1: warning: Class WrapperManager implements the interface QQmlParserStatus but does not list it in Q_INTERFACES. qobject_cast to QQmlParserStatus will not work!
[296/956] Automatic MOC for target quickshell-io
AutoMoc: /home/viscountexx/quickshell/src/io/jsonadapter.hpp:114:1: warning: Class JsonAdapter implements the interface QQmlParserStatus but does not list it in Q_INTERFACES. qobject_cast to QQmlParserStatus will not work!
[302/956] Automatic MOC for target quickshell-hyprland-focus-grab
AutoMoc: /home/viscountexx/quickshell/src/wayland/hyprland/focus_grab/qml.hpp:109:1: warning: Class HyprlandFocusGrab implements the interface QQmlParserStatus but does not list it in Q_INTERFACES. qobject_cast to QQmlParserStatus will not work!
[337/956] Automatic QML type registration for target quickshell-dbusmenu
Warning: dbusmenu.hpp:48: QsMenuEntry is used as base type but cannot be found.
[349/956] Automatic QML type registration for target quickshell-x11
Warning: panel_window.hpp:29: ProxyWindowBase is used as base type but cannot be found.
[379/956] Automatic QML type registration for target quickshell-io
Warning: socket.hpp:94: Reloadable is used as base type but cannot be found.
[381/956] Generating .qsb/shaders/cliprect.frag.qsb
spirv-opt -O /tmp/nix-shell-1648-0/qsb-AHSJEk/qsb_spv_temp -o /tmp/nix-shell-1648-0/qsb-AHSJEk/qsb_spv_temp_out
[382/956] Generating .qsb/shaders/cliprect-ub.frag.qsb
spirv-opt -O /tmp/nix-shell-1648-0/qsb-TybCvr/qsb_spv_temp -o /tmp/nix-shell-1648-0/qsb-TybCvr/qsb_spv_temp_out
[503/956] Automatic QML type registration for target quickshell-core
Warning: objectrepeater.hpp:18: ObjectModel<QObject> is used as base type but cannot be found.
[510/956] Automatic QML type registration for target quickshell-window
Warning: windowinterface.hpp:48: Reloadable is used as base type but cannot be found.
Warning: proxywindow.hpp:36: Reloadable is used as base type but cannot be found.
[548/956] Automatic QML type registration for target quickshell-wayland
Warning: session_lock.hpp:56: Reloadable is used as base type but cannot be found.
Warning: session_lock.hpp:110: Reloadable is used as base type but cannot be found.
[956/956] Linking CXX executable src/quickshell
clang++: warning: argument unused during compilation: '-Wa,--compress-debug-sections' [-Wunused-command-line-argument]

[nix-shell:~/quickshell]$ ./build/src/quickshell
Could not find "default" config directory or shell.qml in any valid config path.
```
> Also are you cross building?

Missed this, but no - I'm using colmena and having it build-on-target for this device, so it's not cross-building from an x86_64 device. I'm pretty sure the build I have is the binary cache pulled down from Hydra, though.
