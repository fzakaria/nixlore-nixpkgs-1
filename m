From: "Tasos" <118274635+soulis-1256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd-boot: Add support for the default option
Date: Thu, 03 Oct 2024 23:38:55 +0000
Message-ID: <346276.patch.1ac022e543b7@nixpkgs.nixlore.dev>
In-Reply-To: <346276@nixpkgs.nixlore.dev>
References: <346276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346276/commits/1ac022e543b76359420a27abe0580bda4835bd0f
X-GitHub-Login: soulis-1256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../loader/systemd-boot/systemd-boot-builder.py |  6 +++++-
 .../boot/loader/systemd-boot/systemd-boot.nix   | 17 +++++++++++++++++
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index d2ba1e54e22e..19bebb571348 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -34,6 +34,7 @@ GRACEFUL = "@graceful@"
 COPY_EXTRA_FILES = "@copyExtraFiles@"
 CHECK_MOUNTPOINTS = "@checkMountpoints@"
 STORE_DIR = "@storeDir@"
+DEFAULT_ENTRY = "@defaultEntry@"
 
 @dataclass
 class BootSpec:
@@ -103,7 +104,10 @@ def generation_conf_filename(profile: str | None, generation: int, specialisatio
 def write_loader_conf(profile: str | None, generation: int, specialisation: str | None) -> None:
     with open(f"{LOADER_CONF}.tmp", 'w') as f:
         f.write(f"timeout {TIMEOUT}\n")
-        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
+        if DEFAULT_ENTRY:
+            f.write(f"default {DEFAULT_ENTRY}\n")
+        else:
+            f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
         if not EDITOR:
             f.write("editor 0\n")
         if REBOOT_FOR_BITLOCKER:
diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 6cab35820c88..c44e77a67c20 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -42,6 +42,8 @@ let
 
     timeout = if config.boot.loader.timeout == null then "menu-force" else config.boot.loader.timeout;
 
+    defaultEntry = if cfg.defaultEntry == null then "" else cfg.defaultEntry;
+
     configurationLimit = if cfg.configurationLimit == null then 0 else cfg.configurationLimit;
 
     inherit (cfg) consoleMode graceful editor rebootForBitlocker;
@@ -351,6 +353,21 @@ in {
     };
   };
 
+    defaultEntry = mkOption {
+      default = null;
+
+      type = types.nullOr types.str;
+
+      description = ''
+        Default boot entry. Sets the "default" configuration option
+        of the loader.conf file.
+
+        If not set, the latest Nix generation will be used as the default entry.
+
+        See <https://www.freedesktop.org/software/systemd/man/latest/loader.conf.html#Options>.
+      '';
+    };
+
   config = mkIf cfg.enable {
     assertions = [
       {
