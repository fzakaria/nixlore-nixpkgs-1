From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] htop: migrate to by-name
Date: Sun, 18 Aug 2024 03:13:56 +0000
Message-ID: <335500.patch.a27157a27b49@nixpkgs.nixlore.dev>
In-Reply-To: <335500@nixpkgs.nixlore.dev>
References: <335500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335500/commits/a27157a27b494a47dea76a0b23ec02cc614858a4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htop/package.nix   | 62 ++++++++++++++++++++++++++++++
 pkgs/tools/system/htop/default.nix | 60 -----------------------------
 pkgs/top-level/all-packages.nix    |  4 --
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/ht/htop/package.nix
 delete mode 100644 pkgs/tools/system/htop/default.nix

diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
new file mode 100644
index 000000000000..adf618140ce9
--- /dev/null
+++ b/pkgs/by-name/ht/htop/package.nix
@@ -0,0 +1,62 @@
+{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config
+, ncurses
+, darwin
+, libcap
+, libnl
+, sensorsSupport ? stdenv.isLinux, lm_sensors
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
+}:
+
+let
+  inherit (darwin) IOKit;
+in
+assert systemdSupport -> stdenv.isLinux;
+stdenv.mkDerivation rec {
+  pname = "htop";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "htop-dev";
+    repo = pname;
+    rev = version;
+    hash = "sha256-qDhQkzY2zj2yxbgFUXwE0MGEgAFOsAhnapUuetO9WTw=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ]
+    ++ lib.optional stdenv.isLinux pkg-config
+  ;
+
+  buildInputs = [ ncurses ]
+    ++ lib.optional stdenv.isDarwin IOKit
+    ++ lib.optionals stdenv.isLinux [ libcap libnl ]
+    ++ lib.optional sensorsSupport lm_sensors
+    ++ lib.optional systemdSupport systemd
+  ;
+
+  configureFlags = [ "--enable-unicode" "--sysconfdir=/etc" ]
+    ++ lib.optionals stdenv.isLinux [
+      "--enable-affinity"
+      "--enable-capabilities"
+      "--enable-delayacct"
+    ]
+    ++ lib.optional sensorsSupport "--enable-sensors"
+  ;
+
+  postFixup =
+    let
+      optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
+    in lib.optionalString (!stdenv.hostPlatform.isStatic) ''
+      ${optionalPatch sensorsSupport "${lm_sensors}/lib/libsensors.so"}
+      ${optionalPatch systemdSupport "${systemd}/lib/libsystemd.so"}
+    '';
+
+  meta = with lib; {
+    description = "Interactive process viewer";
+    homepage = "https://htop.dev";
+    license = licenses.gpl2Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ rob relrod SuperSandro2000 ];
+    changelog = "https://github.com/htop-dev/htop/blob/${version}/ChangeLog";
+    mainProgram = "htop";
+  };
+}
diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
deleted file mode 100644
index 55e9b5e9365c..000000000000
--- a/pkgs/tools/system/htop/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config
-, ncurses
-, IOKit
-, libcap
-, libnl
-, sensorsSupport ? stdenv.isLinux, lm_sensors
-, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
-}:
-
-assert systemdSupport -> stdenv.isLinux;
-
-stdenv.mkDerivation rec {
-  pname = "htop";
-  version = "3.3.0";
-
-  src = fetchFromGitHub {
-    owner = "htop-dev";
-    repo = pname;
-    rev = version;
-    hash = "sha256-qDhQkzY2zj2yxbgFUXwE0MGEgAFOsAhnapUuetO9WTw=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ]
-    ++ lib.optional stdenv.isLinux pkg-config
-  ;
-
-  buildInputs = [ ncurses ]
-    ++ lib.optional stdenv.isDarwin IOKit
-    ++ lib.optionals stdenv.isLinux [ libcap libnl ]
-    ++ lib.optional sensorsSupport lm_sensors
-    ++ lib.optional systemdSupport systemd
-  ;
-
-  configureFlags = [ "--enable-unicode" "--sysconfdir=/etc" ]
-    ++ lib.optionals stdenv.isLinux [
-      "--enable-affinity"
-      "--enable-capabilities"
-      "--enable-delayacct"
-    ]
-    ++ lib.optional sensorsSupport "--enable-sensors"
-  ;
-
-  postFixup =
-    let
-      optionalPatch = pred: so: lib.optionalString pred "patchelf --add-needed ${so} $out/bin/htop";
-    in lib.optionalString (!stdenv.hostPlatform.isStatic) ''
-      ${optionalPatch sensorsSupport "${lm_sensors}/lib/libsensors.so"}
-      ${optionalPatch systemdSupport "${systemd}/lib/libsystemd.so"}
-    '';
-
-  meta = with lib; {
-    description = "Interactive process viewer";
-    homepage = "https://htop.dev";
-    license = licenses.gpl2Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ rob relrod SuperSandro2000 ];
-    changelog = "https://github.com/htop-dev/htop/blob/${version}/ChangeLog";
-    mainProgram = "htop";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 555a0623866e..5105874c22d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26416,10 +26416,6 @@ with pkgs;
 
   hostapd = callPackage ../os-specific/linux/hostapd { };
 
-  htop = callPackage ../tools/system/htop {
-    inherit (darwin) IOKit;
-  };
-
   humility = callPackage ../development/tools/rust/humility {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
