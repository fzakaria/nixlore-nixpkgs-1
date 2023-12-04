From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Flutter Flake
Date: Mon, 04 Dec 2023 16:43:57 +0000
Message-ID: <267263.c1839041882@nixpkgs.nixlore.dev>
In-Reply-To: <267263@nixpkgs.nixlore.dev>
References: <267263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267263#issuecomment-1839041882
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I can't run the emulator with @hatch01 's devshell on sway. I use this commit https://github.com/hatch01/nix-flutter-tests/commit/266a87c3820fcf357031765c08f3c7af2f6a693c to enable emulator support on x86_64. Here is my script to test emulator running.

```shell
export ANDROID_AVD_NAME=device
export ANDROID_USER_HOME=$(mktemp -d $TMPDIR/nix-android-user-home-XXXX)
export ANDROID_AVD_HOME=$ANDROID_USER_HOME/avd
yes "" | avdmanager create avd --force -n $ANDROID_AVD_NAME -k "system-images;android-33;google_apis_playstore;x86_64" -p $ANDROID_AVD_HOME
echo
echo "========================"
echo
env | grep QT_
echo
echo "========================"
echo
emulator -avd device -verbose
echo
echo "========================"
echo
unset $(env | grep '^QT_' | awk -F= '{print $1}')
emulator -avd device -verbose
```

The emulator first complains that `Warning: Could not find the Qt platform plugin "wayland" in "/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/qt/plugins" ((null):0, (null))
Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.` It didn't find the QT plugin.

When I unset `QT` related environment variables (especially `QT_QPA_PLATFORM` I think), the emulator directly crashed by SIGABRT.
![screenshot-2023-12-05-00-37-01](https://github.com/NixOS/nixpkgs/assets/32609395/2ac9b607-da8f-4784-8635-f16007d13417)
 

Here is the full output.
```
[=======================================] 100% Fetch remote repository...
Auto-selecting single ABI x86_64
Do you wish to create a custom hardware profile? [no]
========================

QT_AUTO_SCREEN_SCALE_FACTOR=1
QT_IM_MODULE=fcitx
QT_PLUGIN_PATH=/nix/store/dagifdkbh755wk353xs9fg3sflp2zy0w-fcitx5-with-addons-5.1.5/lib/qt-6/plugins:/home/e/.nix-profile/lib/qt-5.15.11/plugins:/home/e/.nix-profile/lib/qt-6/plugins:/nix/profile/lib/qt-5.15.11/plugins:/nix/profile/lib/qt-6/plugins:/home/e/.local/state/nix/profile/lib/qt-5.15.11/plugins:/home/e/.local/state/nix/profile/lib/qt-6/plugins:/etc/profiles/per-user/e/lib/qt-5.15.11/plugins:/etc/profiles/per-user/e/lib/qt-6/plugins:/nix/var/nix/profiles/default/lib/qt-5.15.11/plugins:/nix/var/nix/profiles/default/lib/qt-6/plugins:/run/current-system/sw/lib/qt-5.15.11/plugins:/run/current-system/sw/lib/qt-6/plugins
QT_QPA_PLATFORM=wayland
QT_QPA_PLATFORMTHEME=gnome
QT_STYLE_OVERRIDE=adwaita
QT_WAYLAND_DISABLE_WINDOWDECORATION=1

========================

INFO    | Android emulator version 34.1.9.0 (build_id 11009885) (CL:N/A)
DEBUG   | Current emulator version 34.1.9 is the same as the required version 34.1.9.
INFO    | Found AVD name 'device'
INFO    | Found AVD target architecture: x86_64
INFO    | argv[0]: '/nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/bin/emulator'; program directory: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator'
INFO    | Found systemPath /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64/
INFO    | emuDirName: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator'
INFO    | try dir /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator
INFO    | Trying emulator path '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64'
INFO    | Found target-specific 64-bit emulator binary: /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64'
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/gles_swiftshader'
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/libstdc++'
DEBUG   | emulator: Running :/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64
DEBUG   | qemu backend: argv[00] = "/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64"
DEBUG   | qemu backend: argv[01] = "-avd"
DEBUG   | qemu backend: argv[02] = "device"
DEBUG   | qemu backend: argv[03] = "-verbose"
DEBUG   | Concatenated backend parameters:  /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64 -avd device -verbose
INFO    | Storing crashdata in: , detection is enabled for process: 264632
WARNING | Crash annotation is very large (22899), only 16384 bytes will be recorded, 6515 bytes are lost.
INFO    | Duplicate loglines will be removed, if you wish to see each individual line launch with the -log-nofilter flag.
DEBUG   | autoconfig: -skin 320x640
DEBUG   | autoconfig: -skindir (null)
DEBUG   | autoconfig: -kernel /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//kernel-ranchu
DEBUG   | Target arch = 'x86_64'
DEBUG   | Auto-detect: Kernel image requires new device naming scheme.
DEBUG   | Auto-detect: Kernel does not support YAFFS2 partitions.
DEBUG   | autoconfig: -ramdisk /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//ramdisk.img
DEBUG   | Using initial system image: /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//system.img
DEBUG   | Using initial vendor image: /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//vendor.img
DEBUG   | autoconfig: -initdata /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/userdata.img
DEBUG   | autoconfig: -cache /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/cache.img
INFO    | Increasing RAM size to 2048MB
DEBUG   | VM heap size 0MB is below hardware specified minimum of 512MB,setting it to that value
DEBUG   | System image is read only
DEBUG   | Found 1 DNS servers:
DEBUG   |       127.0.0.53
DEBUG   | found magic skin width=320 height=640 bpp=16
DEBUG   | Starting hostapd main loop.
WARNING | File System is not ext4, disable QuickbootFileBacked feature
DEBUG   | Creating ext4 userdata partition: /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/data
Creating filesystem with parameters:
    Size: 6442450944
    Block size: 4096
    Blocks per group: 32768
    Inodes per group: 8192
    Inode size: 256
    Journal blocks: 24576
    Label:
    Blocks: 1572864
    Block groups: 48
    Reserved block group size: 383
Created filesystem with 31/393216 inodes and 52359/1572864 blocks
DEBUG   | convert img from ext4 /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/userdata-qemu.img to qcow2 image /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/userdata-qemu.img.tmp.qcow2  succeeded, using 288 mini seconds
DEBUG   | Creating empty ext4 cache partition: /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/cache.img
Creating filesystem with parameters:
    Size: 69206016
    Block size: 4096
    Blocks per group: 32768
    Inodes per group: 4224
    Inode size: 256
    Journal blocks: 1024
    Label:
    Blocks: 16896
    Block groups: 1
    Reserved block group size: 7
Created filesystem with 11/4224 inodes and 1302/16896 blocks
DEBUG   | CPU Acceleration: working
DEBUG   | CPU Acceleration status: KVM (version 12) is installed and usable.
DEBUG   | handleCpuAcceleration: feature check for hvf
DEBUG   | Bluetooth requested by guest
DEBUG   | started modem simulator host server at port: 24697
INFO    | Warning: Could not find the Qt platform plugin "wayland" in "/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/qt/plugins" ((null):0, (null))
Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
 ((null):0, (null))
INFO    | Fatal: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: xcb.
 ((null):0, (null))
[264636:264636:20231205,003453.659821:ERROR elf_dynamic_array_reader.h:64] tag not found
[264636:264636:20231205,003453.660531:ERROR elf_dynamic_array_reader.h:64] tag not found
[264636:264636:20231205,003453.660548:ERROR process_memory_range.cc:75] read out of range
[1]    264632 IOT instruction (core dumped)  emulator -avd device -verbose

========================

INFO    | Android emulator version 34.1.9.0 (build_id 11009885) (CL:N/A)
DEBUG   | Current emulator version 34.1.9 is the same as the required version 34.1.9.
INFO    | Found AVD name 'device'
INFO    | Found AVD target architecture: x86_64
INFO    | argv[0]: '/nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/bin/emulator'; program directory: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator'
INFO    | Found systemPath /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64/
INFO    | emuDirName: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator'
INFO    | try dir /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator
INFO    | Trying emulator path '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64'
INFO    | Found target-specific 64-bit emulator binary: /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64'
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/gles_swiftshader'
INFO    | Adding library search path: '/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/libstdc++'
DEBUG   | emulator: Running :/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64
DEBUG   | qemu backend: argv[00] = "/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64"
DEBUG   | qemu backend: argv[01] = "-avd"
DEBUG   | qemu backend: argv[02] = "device"
DEBUG   | qemu backend: argv[03] = "-verbose"
DEBUG   | Concatenated backend parameters:  /nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/qemu/linux-x86_64/qemu-system-x86_64 -avd device -verbose
INFO    | Storing crashdata in: , detection is enabled for process: 264673
WARNING | Crash annotation is very large (22134), only 16384 bytes will be recorded, 5750 bytes are lost.
INFO    | Duplicate loglines will be removed, if you wish to see each individual line launch with the -log-nofilter flag.
DEBUG   | autoconfig: -skin 320x640
DEBUG   | autoconfig: -skindir (null)
DEBUG   | autoconfig: -kernel /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//kernel-ranchu
DEBUG   | Target arch = 'x86_64'
DEBUG   | Auto-detect: Kernel image requires new device naming scheme.
DEBUG   | Auto-detect: Kernel does not support YAFFS2 partitions.
DEBUG   | autoconfig: -ramdisk /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//ramdisk.img
DEBUG   | Using initial system image: /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//system.img
DEBUG   | Using initial vendor image: /nix/store/a6zm4lvs7a9nbripi3gf7d7xc9pc4a91-androidsdk/libexec/android-sdk/system-images/android-33/google_apis_playstore/x86_64//vendor.img
DEBUG   | autoconfig: -data /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/userdata-qemu.img
DEBUG   | autoconfig: -initdata /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/userdata.img
DEBUG   | autoconfig: -cache /tmp/nix-shell.8bsZtY/nix-android-user-home-EVoe/avd/../avd/cache.img
INFO    | Increasing RAM size to 2048MB
DEBUG   | VM heap size 0MB is below hardware specified minimum of 512MB,setting it to that value
DEBUG   | System image is read only
DEBUG   | Found 1 DNS servers:
DEBUG   |       127.0.0.53
DEBUG   | Starting hostapd main loop.
DEBUG   | found magic skin width=320 height=640 bpp=16
WARNING | File System is not ext4, disable QuickbootFileBacked feature
DEBUG   | CPU Acceleration: working
DEBUG   | CPU Acceleration status: KVM (version 12) is installed and usable.
DEBUG   | handleCpuAcceleration: feature check for hvf
DEBUG   | Bluetooth requested by guest
DEBUG   | started modem simulator host server at port: 34901
INFO    | Warning: Could not find the Qt platform plugin "wayland" in "/nix/store/fb1l88r4gyd2b81m8iaxz4yz8ywnb6al-android-sdk-emulator-34.1.9/libexec/android-sdk/emulator/lib64/qt/plugins" ((null):0, (null))
```
