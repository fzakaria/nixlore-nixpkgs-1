From: "scrufulufugus" <smonson@irbash.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] system76-scheduler: migrate to pkgs/by-name format
Date: Thu, 19 Sep 2024 01:37:57 +0000
Message-ID: <342921.patch.85fb7b993fdb@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921/commits/85fb7b993fdb8d17564628a6d62f262fd9c0018d
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/desktops/system76-scheduler.nix  |  2 +-
 .../01-fix-pipewire-paths.kdl                 |  8 ++++
 .../by-name/sy/system76-scheduler/package.nix | 44 +++++++++++++++++++
 .../01-fix-pipewire-paths.kdl                 |  8 ----
 .../linux/system76-scheduler/default.nix      | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 6 files changed, 53 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl
 create mode 100644 pkgs/by-name/sy/system76-scheduler/package.nix
 delete mode 100644 pkgs/os-specific/linux/system76-scheduler/01-fix-pipewire-paths.kdl
 delete mode 100644 pkgs/os-specific/linux/system76-scheduler/default.nix

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index 436fc5b14bd2..b8f80276ef76 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -252,7 +252,7 @@ in {
         # No custom settings: just use stock configuration with a fix for Pipewire
         "system76-scheduler/config.kdl".source = "${cfg.package}/data/config.kdl";
         "system76-scheduler/process-scheduler/00-dist.kdl".source = "${cfg.package}/data/pop_os.kdl";
-        "system76-scheduler/process-scheduler/01-fix-pipewire-paths.kdl".source = ../../../../pkgs/os-specific/linux/system76-scheduler/01-fix-pipewire-paths.kdl;
+        "system76-scheduler/process-scheduler/01-fix-pipewire-paths.kdl".source = ../../../../pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl;
       })
 
       (let
diff --git a/pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl b/pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl
new file mode 100644
index 000000000000..1ce08e2d3436
--- /dev/null
+++ b/pkgs/by-name/sy/system76-scheduler/01-fix-pipewire-paths.kdl
@@ -0,0 +1,8 @@
+assignments {
+  sound-server {
+    // original config matches on /usr/bin/..., but this is NixOS
+    pipewire
+    pipewire-pulse
+    jackd
+  }
+}
diff --git a/pkgs/by-name/sy/system76-scheduler/package.nix b/pkgs/by-name/sy/system76-scheduler/package.nix
new file mode 100644
index 000000000000..9378c59ee063
--- /dev/null
+++ b/pkgs/by-name/sy/system76-scheduler/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+, pipewire
+, pkg-config
+, bcc
+, dbus }:
+
+let
+  version = "2.0.1";
+in rustPlatform.buildRustPackage {
+  pname = "system76-scheduler";
+  inherit version;
+  src = fetchFromGitHub {
+    owner = "pop-os";
+    repo = "system76-scheduler";
+    rev = version;
+    hash = "sha256-o4noaLBXHDe7pMBHfQ85uzKJzwbBE5mkWq8h9l6iIZs=";
+  };
+  cargoHash = "sha256-hpFDAhOzm4v3lBWwAl/10pS5xvKCScdKsp5wpCeQ+FE=";
+
+  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
+  buildInputs = [ dbus pipewire ];
+
+  EXECSNOOP_PATH = "${bcc}/bin/execsnoop";
+
+  # tests don't build
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/data
+    install -D -m 0644 data/com.system76.Scheduler.conf $out/etc/dbus-1/system.d/com.system76.Scheduler.conf
+    install -D -m 0644 data/*.kdl $out/data/
+  '';
+
+  meta = with lib; {
+    description = "System76 Scheduler";
+    mainProgram = "system76-scheduler";
+    homepage = "https://github.com/pop-os/system76-scheduler";
+    license = licenses.mpl20;
+    platforms = [ "x86_64-linux" "x86-linux" "aarch64-linux" ];
+    maintainers = [ maintainers.cmm ];
+  };
+}
diff --git a/pkgs/os-specific/linux/system76-scheduler/01-fix-pipewire-paths.kdl b/pkgs/os-specific/linux/system76-scheduler/01-fix-pipewire-paths.kdl
deleted file mode 100644
index 1ce08e2d3436..000000000000
--- a/pkgs/os-specific/linux/system76-scheduler/01-fix-pipewire-paths.kdl
+++ /dev/null
@@ -1,8 +0,0 @@
-assignments {
-  sound-server {
-    // original config matches on /usr/bin/..., but this is NixOS
-    pipewire
-    pipewire-pulse
-    jackd
-  }
-}
diff --git a/pkgs/os-specific/linux/system76-scheduler/default.nix b/pkgs/os-specific/linux/system76-scheduler/default.nix
deleted file mode 100644
index 9378c59ee063..000000000000
--- a/pkgs/os-specific/linux/system76-scheduler/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, fetchFromGitHub
-, rustPlatform
-, pipewire
-, pkg-config
-, bcc
-, dbus }:
-
-let
-  version = "2.0.1";
-in rustPlatform.buildRustPackage {
-  pname = "system76-scheduler";
-  inherit version;
-  src = fetchFromGitHub {
-    owner = "pop-os";
-    repo = "system76-scheduler";
-    rev = version;
-    hash = "sha256-o4noaLBXHDe7pMBHfQ85uzKJzwbBE5mkWq8h9l6iIZs=";
-  };
-  cargoHash = "sha256-hpFDAhOzm4v3lBWwAl/10pS5xvKCScdKsp5wpCeQ+FE=";
-
-  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
-  buildInputs = [ dbus pipewire ];
-
-  EXECSNOOP_PATH = "${bcc}/bin/execsnoop";
-
-  # tests don't build
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $out/data
-    install -D -m 0644 data/com.system76.Scheduler.conf $out/etc/dbus-1/system.d/com.system76.Scheduler.conf
-    install -D -m 0644 data/*.kdl $out/data/
-  '';
-
-  meta = with lib; {
-    description = "System76 Scheduler";
-    mainProgram = "system76-scheduler";
-    homepage = "https://github.com/pop-os/system76-scheduler";
-    license = licenses.mpl20;
-    platforms = [ "x86_64-linux" "x86-linux" "aarch64-linux" ];
-    maintainers = [ maintainers.cmm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49abf31d946d..977517937697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26394,8 +26394,6 @@ with pkgs;
 
   system76-power = callPackage ../os-specific/linux/system76-power { };
 
-  system76-scheduler = callPackage ../os-specific/linux/system76-scheduler { };
-
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
