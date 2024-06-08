From: "Caleb Stewart" <caleb.stewart94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/looking-glass: init module
Date: Sat, 08 Jun 2024 07:45:47 +0000
Message-ID: <318204.patch.cf0e472aab4a@nixpkgs.nixlore.dev>
In-Reply-To: <318204@nixpkgs.nixlore.dev>
References: <318204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318204/commits/cf0e472aab4a49759655abd5fcbed18f9bef1146
X-GitHub-Login: calebstewart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add module for automatically configuring Looking Glass client and
associated shared memory and/or KVMFR devices for interacting with guest
VMs.
---
 maintainers/maintainer-list.nix               |   6 +
 nixos/modules/module-list.nix                 |   1 +
 .../programs/looking-glass/default.nix        | 188 ++++++++++++++++++
 .../programs/looking-glass/looking-glass.md   |  63 ++++++
 .../programs/looking-glass/types/app.nix      |  33 +++
 .../programs/looking-glass/types/audio.nix    |  27 +++
 .../programs/looking-glass/types/default.nix  |  51 +++++
 .../programs/looking-glass/types/egl.nix      |  69 +++++++
 .../programs/looking-glass/types/input.nix    |  83 ++++++++
 .../programs/looking-glass/types/keys.nix     | 128 ++++++++++++
 .../programs/looking-glass/types/opengl.nix   |  27 +++
 .../programs/looking-glass/types/spice.nix    |  75 +++++++
 .../programs/looking-glass/types/wayland.nix  |  15 ++
 .../programs/looking-glass/types/win.nix      | 159 +++++++++++++++
 14 files changed, 925 insertions(+)
 create mode 100644 nixos/modules/programs/looking-glass/default.nix
 create mode 100644 nixos/modules/programs/looking-glass/looking-glass.md
 create mode 100644 nixos/modules/programs/looking-glass/types/app.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/audio.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/default.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/egl.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/input.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/keys.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/opengl.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/spice.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/wayland.nix
 create mode 100644 nixos/modules/programs/looking-glass/types/win.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 58e31f454f06..65777337b316 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3232,6 +3232,12 @@
     githubId = 1516457;
     name = "Christian Albrecht";
   };
+  calebstewart = {
+    email = "caleb.stewart94@gmail.com";
+    github = "calebstewart";
+    githubId = 7529189;
+    name = "Caleb Stewart";
+  };
   callahad = {
     email = "dan.callahan@gmail.com";
     github = "callahad";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8d485f694cc..2a598f343670 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -224,6 +224,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/looking-glass/default.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/looking-glass/default.nix b/nixos/modules/programs/looking-glass/default.nix
new file mode 100644
index 000000000000..d6fee5c219d8
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/default.nix
@@ -0,0 +1,188 @@
+{config, pkgs, lib, ...}:
+let
+  cfg = config.programs.looking-glass;
+
+  # Generate the looking-glass-client configuration where boolean values
+  # are encoded as "yes" or "no".
+  generateConfig = settings: lib.generators.toINI {
+    mkKeyValue = lib.generators.mkKeyValueDefault {
+      mkValueString = v:
+        if (true == v) then "yes"
+        else if (false == v) then "no"
+        else (lib.generators.mkValueStringDefault {} v);
+    } "=";
+  } settings;
+in {
+  meta = {
+    maintainers = with lib.maintainers; [
+      calebstewart
+    ];
+
+    doc = ./looking-glass.md;
+  };
+
+  options.programs.looking-glass = {
+    enable = lib.mkEnableOption "looking-glass";
+    package = lib.mkPackageOption pkgs "looking-glass-client" {};
+
+    # Options for using the KVM Frame Relay Kernel Module
+    kvmfr = {
+      enable = lib.mkEnableOption "KVM Frame Relay (kvmfr)";
+
+      package = lib.mkPackageOption config.boot.kernelPackages "kvmfr" {
+        pkgsText = "config.boot.kernelPackages";
+      };
+
+      owner = lib.mkOption {
+        description = "Owner of the kvmfr device file(s). You probably want to set this to the name of the user who will run looking-glass-client.";
+        default = "kvm";
+        example = "your-user-name";
+        type = lib.types.str;
+      };
+
+      group = lib.mkOption {
+        description = "Group of the kvmfr device file(s)";
+        default = "kvm";
+        example = "kvm";
+        type = lib.types.str;
+      };
+
+      sizeMB = lib.mkOption {
+        description = "Size (in megabytes) of the kvmfr device";
+        default = 32;
+        example = 128;
+        type = lib.types.ints.positive;
+      };
+
+      configureDeviceACLs = lib.mkOption {
+        description = ''
+          Configure libvirtd's qemu.conf to include the kvmfr device in the
+          cgroup_device_acl setting. When enabled, this module adds a block
+          to the 'virtualisation.libvirtd.qemu.verbatimConfig' option which
+          sets cgroup_device_acl to the default list of devices along with
+          the kvmfr0 device. You probably want this enabled unless you
+          explicitly set the 'verbatimConfig' option elsewhere.
+
+          If you already set a custom value for cgroup_device_acl, you should
+          not enable this option. Instead, add '/dev/kvmfr0' to the setting
+          yourself.
+
+          If you do not add '/dev/kvmfr0' to the list or enable this option,
+          any VMs attempting to utilize kvmfr will fail to start, and libvirt
+          will report a Permission Denied error.
+        '';
+        default = false;
+        example = true;
+        type = lib.types.bool;
+      };
+    };
+
+    # Options for creating the /dev/shm shared memory file
+    shm = {
+      enable = lib.mkEnableOption "Shared Memory Frame Relay";
+
+      owner = lib.mkOption {
+        description = "Owner of the shared memory file";
+        default = "kvm";
+        example = "your-user-name";
+        type = lib.types.str;
+      };
+
+      name = lib.mkOption {
+        description = "Name of the shared memory file under /dev/shm";
+        default = "looking-glass";
+        example = "looking-glass";
+      };
+    };
+
+    # Client configuration (written to /etc/looking-glass-client.ini)
+    settings = lib.mkOption {
+      description = "Looking Glass client configuration";
+      default = {};
+      type = lib.types.submodule ./types/default.nix;
+
+      example = {
+        app.shmFile = "/dev/kvmfr0";
+        input.escapeKey = "KEY_RIGHTCTRL";
+
+        win = {
+          fullScreen = true;
+          noScreensaver = true;
+          showFPS = true;
+        };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    warnings = lib.lists.optional (!cfg.kvmfr.enable && !cfg.shm.enable) ''
+    Neither the shared memory nor kvmfr kernel module are enabled.
+    You must configure one of these manually or set one of programs.looking-glass.kvmfr.enable
+    or programs.looking-glass.shm.enable to have them automatically configured.
+    '';
+
+    # Install looking glass
+    environment.systemPackages = [cfg.package];
+
+    # Optionally install the kvmfr kernel module
+    boot.extraModulePackages = lib.lists.optional cfg.kvmfr.enable cfg.kvmfr.package;
+
+    # Create the configuration file if requested
+    environment.etc = {
+      # Write the looking glass configuration
+      "looking-glass-client.ini".text = generateConfig cfg.settings;
+
+      # Set the frame size if kvmfr is enabled
+      "modprobe.d/kvmfr.conf" = {
+        enable = cfg.kvmfr.enable;
+        text = ''
+          options kvmfr static_size_mb=${builtins.toString cfg.kvmfr.sizeMB}
+        '';
+      };
+
+      # Load the kvmfr module at boot if enabled
+      "modules-load.d/kvmfr.conf" = {
+        enable = cfg.kvmfr.enable;
+        text = ''
+          # KVMFR Looking Glass Module
+          kvmfr
+        '';
+      };
+    };
+
+    # Automatically apply permissions to the kvmfr device as requested
+    services.udev.packages = lib.lists.optional cfg.kvmfr.enable (pkgs.writeTextFile {
+      name = "99-looking-glass-kvmfr.rules";
+      destination = "/etc/udev/rules.d/99-looking-glass-kvmfr.rules";
+      text = ''
+        SUBSYSTEM=="kvmfr", OWNER="${cfg.kvmfr.owner}", GROUP="${cfg.kvmfr.group}", MODE="0660"
+      '';
+    });
+
+    # Create the /dev/shm file if requested
+    systemd.tmpfiles.rules = lib.lists.optional cfg.shm.enable ''
+      f /dev/shm/${cfg.shm.name} 0660 ${cfg.shm.owner} qemu-libvirtd -
+    '';
+
+    # Allow access to the kvmfr device from the libvirt cgroups
+    virtualisation.libvirtd.qemu.verbatimConfig = lib.strings.optionalString (cfg.kvmfr.enable && cfg.kvmfr.configureDeviceACLs) ''
+      cgroup_device_acl = [
+        "/dev/null", "/dev/full", "/dev/zero",
+        "/dev/random", "/dev/urandom",
+        "/dev/ptmx", "/dev/kvm", "/dev/kqemu",
+        "/dev/rtc","/dev/hpet", "/dev/vfio/vfio",
+        "/dev/kvmfr0"
+      ]
+    '';
+
+    # Add libvirt-qemu apparmor policy allowing rw access to kvmfr device if apparmor is enabled
+    security.apparmor.packages = lib.lists.optional (cfg.kvmfr.enable && config.security.apparmor.enable) (pkgs.writeTextFile {
+      name = "looking-glass-kvmfr-apparmor-policy";
+      destination = "/etc/apparmor.d/local/abstractions/libvirt-qemu";
+      text = ''
+        # Looking Glass
+        /dev/kvmfr0 rw,
+      '';
+    });
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/looking-glass.md b/nixos/modules/programs/looking-glass/looking-glass.md
new file mode 100644
index 000000000000..d461ddbb54c3
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/looking-glass.md
@@ -0,0 +1,63 @@
+# Looking Glass {#modules-programs-looking-glass}
+[Looking Glass] is an open source application that allows the use of a KVM (Kernel-based Virtual Machine) configured for VGA PCI Pass-through without an attached physical monitor, keyboard or mouse. This is the final step required to move away from dual booting with other operating systems for legacy programs that require high performance graphics.
+
+For details on the installation process being automated through this module, please refer to
+the official [Looking Glass installation instructions].
+
+## Basic Usage {#modules-programs-looking-glass-usage}
+The module installs the `looking-glass-client` package by default, and has options to configure
+the client using the system-wide configuration file. All client options are available as typed
+Nix expressions. Additionally, the module provides options to configure the `kvmfr` kernel module
+for DMA-assisted frame transfer or the simple Shared Memory file.
+
+```nix
+{
+  programs.looking-glass = {
+    # Install the client package
+    enable = true;
+
+    # Install the kvmfr kernel module, and configure it
+    # for access from the user named 'caleb'.
+    kvmfr = {
+      enable = true;
+      owner = "caleb";
+      sizeMB = 128;
+      configureDeviceACLs = true;
+    };
+
+    # Setup client settings
+    settings = {
+      app.shmFile = "/dev/kvmfr0";
+      input.escapeKey = "KEY_RIGHTCTRL";
+    };
+  };
+}
+```
+
+## KVM Frame Relay (KVMFR) {#modules-programs-looking-glass-kvmfr}
+The `kvmfr` kernel module provides DMA-accelerated frame transfer between the guest and host.
+Enabling `kvmfr` in this module will add the `kvmfr` module to `boot.extraModulePackages`.
+Additionally, the module will configured to load at boot.
+
+In order for `libvirt` to start VMs which use the `kvmfr` device, the device file must be
+added to the `cgroup_device_acl` list within `qemu.conf`. If the `kvmfr.configureDeviceACLs`
+option is enabled, this module will configure this automatically be adding a block to
+`virtualisation.libvirtd.qemu.verbatimConfig`. The option is not enabled by default, but
+is likely what you want. However, if you modify `cgroup_device_acl` elsewhere, you should
+not enable this option and should instead manually ensure that `/dev/kvmfr0` is added to
+the list. If the device is not listed in that option, your VMs will fail to start with
+a Permission Denied error.
+
+You should also set the `kvmfr.owner` option to the name of the user which will be using
+the Looking Glass client. This module will set the owner of the device file to this user
+which enables that user to interact with the device file. If this is not set, you will
+not be able to run the client as you will not have read/write access to the device.
+
+## Shared Memory {#modules-programs-looking-glass-shm}
+If you choose to use the shared memory file, the only extra configuration you need is
+`shm.owner`. This functions similarly to `kvmfr.owner`. The shared memory file will
+be owned by the specified user. It should be set to the name of the user who will be
+using the Looking Glass client.
+
+[Looking Glass installation instructions]: https://looking-glass.io/docs/B7-rc1/install/
+[Looking Glass]: https://looking-glass.io
diff --git a/nixos/modules/programs/looking-glass/types/app.nix b/nixos/modules/programs/looking-glass/types/app.nix
new file mode 100644
index 000000000000..2c3f0b501b01
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/app.nix
@@ -0,0 +1,33 @@
+{lib, ...}: {
+  options = {
+    renderer = lib.mkOption {
+      description = "Specify the renderer to use";
+      default = "auto";
+      type = lib.types.str;
+    };
+
+    cursorPollInterval = lib.mkOption {
+      description = "How often to check for a cursor update in microseconds";
+      default = 1000;
+      type = lib.types.ints.positive;
+    };
+
+    framePollInterval = lib.mkOption {
+      description = "How often to check for a frame update in microseconds";
+      default = 1000;
+      type = lib.types.ints.positive;
+    };
+
+    allowDMA = lib.mkOption {
+      description = "Allow DMA transfers if supported";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    shmFile = lib.mkOption {
+      description = "Path to the shared memory file or kvmfr device";
+      default = "/dev/kvmfr0";
+      type = lib.types.str;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/audio.nix b/nixos/modules/programs/looking-glass/types/audio.nix
new file mode 100644
index 000000000000..7df514383426
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/audio.nix
@@ -0,0 +1,27 @@
+{lib, ...}: {
+  options = {
+    periodSize = lib.mkOption {
+      description = "Requested audio device period size in samples";
+      default = 2048;
+      type = lib.types.ints.positive;
+    };
+
+    bufferLatency = lib.mkOption {
+      description = "Additional buffer latency in milliseconds";
+      default = 13;
+      type = lib.types.ints.positive;
+    };
+
+    micDefault = lib.mkOption {
+      description = "Default action when an application opens the microphone";
+      default = "prompt";
+      type = lib.types.enum ["prompt" "allow" "deny"];
+    };
+
+    micShowIndicator = lib.mkOption {
+      description = "Display microphone usage indicator";
+      default = true;
+      type = lib.types.bool;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/default.nix b/nixos/modules/programs/looking-glass/types/default.nix
new file mode 100644
index 000000000000..f0730a65c522
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/default.nix
@@ -0,0 +1,51 @@
+{config, lib, ...}: {
+  options = {
+    app = lib.mkOption {
+      description = "Application-wide configuration";
+      default = {};
+      type = lib.types.submodule ./app.nix;
+    };
+
+    win = lib.mkOption {
+      description = "Window configuration";
+      default = {};
+      type = lib.types.submodule ./win.nix;
+    };
+
+    input = lib.mkOption {
+      description = "Input configuration";
+      default = {};
+      type = lib.types.submodule ./input.nix;
+    };
+
+    spice = lib.mkOption {
+      description = "Spice agent configuration";
+      default = {};
+      type = lib.types.submodule ./spice.nix;
+    };
+
+    audio = lib.mkOption {
+      description = "Audio configuration";
+      default = {};
+      type = lib.types.submodule ./audio.nix;
+    };
+
+    egl = lib.mkOption {
+      description = "EGL configuration";
+      default = {};
+      type = lib.types.submodule ./egl.nix;
+    };
+
+    opengl = lib.mkOption {
+      description = "OpenGL configuration";
+      default = {};
+      type = lib.types.submodule ./opengl.nix;
+    };
+
+    wayland = lib.mkOption {
+      description = "Wayland configuration";
+      default = {};
+      type = lib.types.submodule ./wayland.nix;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/egl.nix b/nixos/modules/programs/looking-glass/types/egl.nix
new file mode 100644
index 000000000000..b7319db52da2
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/egl.nix
@@ -0,0 +1,69 @@
+{lib, ...}: {
+  options = {
+    vsync = lib.mkOption {
+      description = "Enable vsync";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    doubleBuffer = lib.mkOption {
+      description = "Enable double buffering";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    multiSample = lib.mkOption {
+      description = "Enable multisampling";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    nvGainMax = lib.mkOption {
+      description = "The maximum night vision gain";
+      default = 1;
+      type = lib.types.int;
+    };
+
+    nvGain = lib.mkOption {
+      description = "The initial night vision gain at startup";
+      default = 0;
+      type = lib.types.int;
+    };
+
+    cbMode = lib.mkOption {
+      description = "Color Blind Mode (0 = Off, 1 = Protanope, 2 = Deuteranope, 3 = Tritanope)";
+      default = 0;
+      type = lib.types.addCheck lib.types.int (x: x >= 0 && x <= 3);
+    };
+
+    scale = lib.mkOption {
+      description = "Set the scale algorithm (0 = auto, 1 = nearest, 2 = linear)";
+      default = 0;
+      type = lib.types.addCheck lib.types.int (x: x >= 0 && x <= 2);
+    };
+
+    debug = lib.mkOption {
+      description = "Enable debug output";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    noBufferAge = lib.mkOption {
+      description = "Disable partial rendering based on buffer age";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    noSwapDamage = lib.mkOption {
+      description = "Disable swapping with damage";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    scalePointer = lib.mkOption {
+      description = "Keep the pointer size 1:1 when downscaling";
+      default = true;
+      type = lib.types.bool;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/input.nix b/nixos/modules/programs/looking-glass/types/input.nix
new file mode 100644
index 000000000000..b7a3034f990e
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/input.nix
@@ -0,0 +1,83 @@
+{lib, ...}: {
+  options = {
+    grabKeyboard = lib.mkOption {
+      description = "Grab the keybaord in capture mode";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    grabKeyboardOnFocus = lib.mkOption {
+      description = "Grab the keyboard when focused";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    releaseKeysOnFocusLoss = lib.mkOption {
+      description = "On focus loss, send key up events to guest for all held keys";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    escapeKey = lib.mkOption {
+      description = "Specify the escape/menu key to use";
+      default = "KEY_SCROLLLOCK";
+      type = import ./keys.nix {
+        inherit lib;
+      };
+    };
+
+    ignoreWindowsKeys = lib.mkOption {
+      description = "Do not pass events for the windows keys to the guest";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    hideCursor = lib.mkOption {
+      description = "Hide the local mouse cursor";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    mouseSens = lib.mkOption {
+      description = "Initial mouse sensitivity when in capture mode (-9 to 9)";
+      default = 0;
+      type = lib.types.addCheck lib.types.int (x: x >= -9 && x <= 9);
+    };
+
+    mouseSmoothing = lib.mkOption {
+      description = "Apply simple mouse smoothing when rawMouse is not in use";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    rawMouse = lib.mkOption {
+      description = "Use RAW mouse input when in capture mode (good for gaming)";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    mouseRedraw = lib.mkOption {
+      description = "Mouse movements trigger redraws (ignore FPS minimum)";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    autoCapture = lib.mkOption {
+      description = "Try to keep the mouse captured when needed";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    captureOnly = lib.mkOption {
+      description = "Only enable input via SPICE if in capture mode";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    helpMenuDelay = lib.mkOption {
+      description = "Show help menu after holding down the escape key for this many milliseconds";
+      default = 200;
+      type = lib.types.ints.positive;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/keys.nix b/nixos/modules/programs/looking-glass/types/keys.nix
new file mode 100644
index 000000000000..4f5839a3415b
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/keys.nix
@@ -0,0 +1,128 @@
+{lib, ...}: lib.types.enum [
+  "KEY_RESERVED"
+  "KEY_ESC"
+  "KEY_1"
+  "KEY_2"
+  "KEY_3"
+  "KEY_4"
+  "KEY_5"
+  "KEY_6"
+  "KEY_7"
+  "KEY_8"
+  "KEY_9"
+  "KEY_0"
+  "KEY_MINUS"
+  "KEY_EQUAL"
+  "KEY_BACKSPACE"
+  "KEY_TAB"
+  "KEY_Q"
+  "KEY_W"
+  "KEY_E"
+  "KEY_R"
+  "KEY_T"
+  "KEY_Y"
+  "KEY_U"
+  "KEY_I"
+  "KEY_O"
+  "KEY_P"
+  "KEY_LEFTBRACE"
+  "KEY_RIGHTBRACE"
+  "KEY_ENTER"
+  "KEY_LEFTCTRL"
+  "KEY_A"
+  "KEY_S"
+  "KEY_D"
+  "KEY_F"
+  "KEY_G"
+  "KEY_H"
+  "KEY_J"
+  "KEY_K"
+  "KEY_L"
+  "KEY_SEMICOLON"
+  "KEY_APOSTROPHE"
+  "KEY_GRAVE"
+  "KEY_LEFTSHIFT"
+  "KEY_BACKSLASH"
+  "KEY_Z"
+  "KEY_X"
+  "KEY_C"
+  "KEY_V"
+  "KEY_B"
+  "KEY_N"
+  "KEY_M"
+  "KEY_COMMA"
+  "KEY_DOT"
+  "KEY_SLASH"
+  "KEY_RIGHTSHIFT"
+  "KEY_KPASTERISK"
+  "KEY_LEFTALT"
+  "KEY_SPACE"
+  "KEY_CAPSLOCK"
+  "KEY_F1"
+  "KEY_F2"
+  "KEY_F3"
+  "KEY_F4"
+  "KEY_F5"
+  "KEY_F6"
+  "KEY_F7"
+  "KEY_F8"
+  "KEY_F9"
+  "KEY_F10"
+  "KEY_NUMLOCK"
+  "KEY_SCROLLLOCK"
+  "KEY_KP7"
+  "KEY_KP8"
+  "KEY_KP9"
+  "KEY_KPMINUS"
+  "KEY_KP4"
+  "KEY_KP5"
+  "KEY_KP6"
+  "KEY_KPPLUS"
+  "KEY_KP1"
+  "KEY_KP2"
+  "KEY_KP3"
+  "KEY_KP0"
+  "KEY_KPDOT"
+  "KEY_102ND"
+  "KEY_F11"
+  "KEY_F12"
+  "KEY_RO"
+  "KEY_HENKAN"
+  "KEY_KATAKANAHIRAGANA"
+  "KEY_MUHENKAN"
+  "KEY_KPENTER"
+  "KEY_RIGHTCTRL"
+  "KEY_KPSLASH"
+  "KEY_SYSRQ"
+  "KEY_RIGHTALT"
+  "KEY_HOME"
+  "KEY_UP"
+  "KEY_PAGEUP"
+  "KEY_LEFT"
+  "KEY_RIGHT"
+  "KEY_END"
+  "KEY_DOWN"
+  "KEY_PAGEDOWN"
+  "KEY_INSERT"
+  "KEY_DELETE"
+  "KEY_MUTE"
+  "KEY_VOLUMEDOWN"
+  "KEY_VOLUMEUP"
+  "KEY_KPEQUAL"
+  "KEY_PAUSE"
+  "KEY_KPCOMMA"
+  "KEY_HANGEUL"
+  "KEY_HANJA"
+  "KEY_YEN"
+  "KEY_LEFTMETA"
+  "KEY_RIGHTMETA"
+  "KEY_COMPOSE"
+  "KEY_NEXTSONG"
+  "KEY_PLAYPAUSE"
+  "KEY_PREVIOUSSONG"
+  "KEY_STOPCD"
+  "KEY_F13"
+  "KEY_F14"
+  "KEY_F15"
+  "KEY_PRINT"
+]
diff --git a/nixos/modules/programs/looking-glass/types/opengl.nix b/nixos/modules/programs/looking-glass/types/opengl.nix
new file mode 100644
index 000000000000..7ec23207fc1c
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/opengl.nix
@@ -0,0 +1,27 @@
+{lib, ...}: {
+  options = {
+    mipmap = lib.mkOption {
+      description = "Enable mipmapping";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    vsync = lib.mkOption {
+      description = "Enable vsync";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    preventBuffer = lib.mkOption {
+      description = "Prevent the driver from buffering frames";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    amdPinnedMem = lib.mkOption {
+      description = "Use GL_AMD_pinned_memory if it is available";
+      default = true;
+      type = lib.types.bool;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/spice.nix b/nixos/modules/programs/looking-glass/types/spice.nix
new file mode 100644
index 000000000000..58794322412b
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/spice.nix
@@ -0,0 +1,75 @@
+{lib, ...}: {
+  options = {
+    enable = lib.mkOption {
+      description = "Enable the built-in SPICE client for input and/or clipboard support";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    host = lib.mkOption {
+      description = "The SPICE server host or UNIX socket";
+      default = "127.0.0.1";
+      type = lib.types.str;
+    };
+
+    port = lib.mkOption {
+      description = "The SPICE server port (0 = unix socket)";
+      default = 5900;
+      type = lib.types.port;
+    };
+
+    input = lib.mkOption {
+      description = "Use SPICE to send keyboard and mouse input events to the guest";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    clipboard = lib.mkOption {
+      description = "Use SPICE to synchronize the clipboard contents with the guest";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    clipboardToVM = lib.mkOption {
+      description = "Allow the clipboard to be synchronized TO the VM";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    clipboardToLocal = lib.mkOption {
+      description = "Allow the clipbaord to be synchronized FROM the VM";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    audio = lib.mkOption {
+      description = "Enable SPICE audio support";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    scaleCursor = lib.mkOption {
+      description = "Scale cursor input position to screen size when up/down scaled";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    captureOnStart = lib.mkOption {
+      description = "Capture mouse and keybaord on start";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    alwaysShowCursor = lib.mkOption {
+      description = "Always show host cursor";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    showCursorDot = lib.mkOption {
+      description = "Use a 'dot' cursor when the window does not have focus";
+      default = true;
+      type = lib.types.bool;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/wayland.nix b/nixos/modules/programs/looking-glass/types/wayland.nix
new file mode 100644
index 000000000000..b254dea93715
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/wayland.nix
@@ -0,0 +1,15 @@
+{lib, ...}: {
+  options = {
+    warpSupport = lib.mkOption {
+      description = "Enable cursor warping";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    fractionScale = lib.mkOption {
+      description = "Enable fractional scale";
+      default = true;
+      type = lib.types.bool;
+    };
+  };
+}
diff --git a/nixos/modules/programs/looking-glass/types/win.nix b/nixos/modules/programs/looking-glass/types/win.nix
new file mode 100644
index 000000000000..164c092ff84a
--- /dev/null
+++ b/nixos/modules/programs/looking-glass/types/win.nix
@@ -0,0 +1,159 @@
+{lib, ...}: {
+  options = {
+    title = lib.mkOption {
+      description = "Window Title";
+      default = "Looking Glass (client)";
+      type = lib.types.str;
+    };
+
+    position = lib.mkOption {
+      description = "Initial window position at startup";
+      default = "center";
+      type = lib.types.str;
+    };
+
+    size = lib.mkOption {
+      description = "Initial window size at startup";
+      default = "1024x768";
+      type = lib.types.str;
+    };
+
+    autoResize = lib.mkOption {
+      description = "Auto resize the window to the guest";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    allowResize = lib.mkOption {
+      description = "Allow the window to be resized manually";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    keepAspect = lib.mkOption {
+      description = "Maintain correct aspect ratio";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    forceAspect = lib.mkOption {
+      description = "Force the window to maintain the aspect ratio";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    dontUpscale = lib.mkOption {
+      description = "Never try to upscale the window";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    intUpscale = lib.mkOption {
+      description = "Allow only integer upscaling";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    shrinkOnUpscale = lib.mkOption {
+      description = "Limit the window dimensions when dontUpscale is enabled";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    borderless = lib.mkOption {
+      description = "Borderless mode";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    fullScreen = lib.mkOption {
+      description = "Launch in fullscreen borderless mode";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    maximize = lib.mkOption {
+      description = "Launch window maximized";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    minimizeOnFocusLoss = lib.mkOption {
+      description = "Minimize window on focus loss";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    fpsMin = lib.mkOption {
+      description = "Frame rate minimum (0 = disabled - not recommended, -1 = auto-detect)";
+      default = -1;
+      type = lib.types.addCheck lib.types.int (x: x == -1 || x >= 0);
+    };
+
+    ignoreQuit = lib.mkOption {
+      description = "Ignore requests to quit (i.e. Alt+F4)";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    noScreensaver = lib.mkOption {
+      description = "Prevent the screensaver from starting";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    autoScreensaver = lib.mkOption {
+      description = "Prevent the screensaver from starting when the guest requests it";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    alerts = lib.mkOption {
+      description = "Show on screen alert messages";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    quickSplash = lib.mkOption {
+      description = "Skip fading out the splash screen when a connection is established";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    overlayDimsDesktop = lib.mkOption {
+      description = "Dim the desktop when in interactive overlay mode";
+      default = true;
+      type = lib.types.bool;
+    };
+
+    rotate = lib.mkOption {
+      description = "Rotate the displayed image (0, 90, 180, 270)";
+      default = 0;
+      type = lib.types.int;
+    };
+
+    uiFont = lib.mkOption {
+      description = "The font to use when rendering on-screen UI";
+      default = "DejaVu Sans Mono";
+      type = lib.types.str;
+    };
+
+    uiSize = lib.mkOption {
+      description = "The font size to use when rendering on-screen UI";
+      default = 14;
+      type = lib.types.ints.positive;
+    };
+
+    jitRender = lib.mkOption {
+      description = "Enable just-in-time rendering";
+      default = false;
+      type = lib.types.bool;
+    };
+
+    showFPS = lib.mkOption {
+      description = "Enable the FPS and UPS display";
+      default = false;
+      type = lib.types.bool;
+    };
+  };
+}
