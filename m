From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.PortMidi: use ALSA fix from wrapper
Date: Sat, 06 Jan 2024 00:09:01 +0000
Message-ID: <279041.patch.5d61c3044ab7@nixpkgs.nixlore.dev>
In-Reply-To: <279041@nixpkgs.nixlore.dev>
References: <279041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279041/commits/5d61c3044ab7e6c93a3d951ffeeacf37e67fb831
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 10 +++---
 .../patches/portmidi-alsa-plugins.patch       | 31 -------------------
 2 files changed, 4 insertions(+), 37 deletions(-)
 delete mode 100644 pkgs/development/haskell-modules/patches/portmidi-alsa-plugins.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 850529f06bdf..3a7231e541f5 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1322,14 +1322,12 @@ self: super: {
     testToolDepends = (drv.testToolDepends or []) ++ [pkgs.postgresql];
   }) super.beam-postgres;
 
-  # PortMidi needs an environment variable to have ALSA find its plugins:
+  # PortMidi needs a wrapper to have ALSA find its plugins:
   # https://github.com/NixOS/nixpkgs/issues/6860
   PortMidi = overrideCabal (drv: {
-    patches = (drv.patches or []) ++ [ ./patches/portmidi-alsa-plugins.patch ];
-    postPatch = (drv.postPatch or "") + ''
-      substituteInPlace portmidi/pm_linux/pmlinuxalsa.c \
-        --replace @alsa_plugin_dir@ "${pkgs.alsa-plugins}/lib/alsa-lib"
-    '';
+    librarySystemDepends = [
+      pkgs.alsa-lib-with-plugins
+    ] ++ (lib.remove pkgs.alsa-lib drv.librarySystemDepends);
   }) super.PortMidi;
 
   # Fix for base >= 4.11
diff --git a/pkgs/development/haskell-modules/patches/portmidi-alsa-plugins.patch b/pkgs/development/haskell-modules/patches/portmidi-alsa-plugins.patch
deleted file mode 100644
index 13860b7cfb7f..000000000000
--- a/pkgs/development/haskell-modules/patches/portmidi-alsa-plugins.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff -Naurd PortMidi-0.2.0.0/portmidi/pm_linux/pmlinuxalsa.c PortMidi-0.2.0.0-alsafix/portmidi/pm_linux/pmlinuxalsa.c
---- PortMidi-0.2.0.0/portmidi/pm_linux/pmlinuxalsa.c	2023-12-13 11:35:12.517413022 +0000
-+++ PortMidi-0.2.0.0-alsafix/portmidi/pm_linux/pmlinuxalsa.c	2023-12-13 11:35:12.565413037 +0000
-@@ -719,6 +719,18 @@
- }
- 
- 
-+static void set_alsa_plugin_path( void )
-+{
-+    char *existing;
-+
-+    existing = getenv("ALSA_PLUGIN_DIR");
-+    if (NULL != existing) {
-+        return;
-+    }
-+    setenv("ALSA_PLUGIN_DIR", "@alsa_plugin_dir@", 0);
-+}
-+
-+
- PmError pm_linuxalsa_init( void )
- {
-     int  err;
-@@ -726,6 +738,8 @@
-     snd_seq_port_info_t *pinfo;
-     unsigned int caps;
- 
-+    set_alsa_plugin_path();
-+
-     /* Previously, the last parameter was SND_SEQ_NONBLOCK, but this 
-      * would cause messages to be dropped if the ALSA buffer fills up.
-      * The correct behavior is for writes to block until there is 
