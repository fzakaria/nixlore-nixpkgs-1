From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxqt-admin: fix ability to set timezone
Date: Thu, 24 Apr 2025 18:55:00 +0000
Message-ID: <401521.patch.d05984b8058e@nixpkgs.nixlore.dev>
In-Reply-To: <401521@nixpkgs.nixlore.dev>
References: <401521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401521/commits/d05984b8058ed316a2e377f30a1c3808ff42228e
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* The timezone database file was not searched for in the correct
  location, giving an empty timezone list. Patch in the correct path.

* The time utility believed it was built on a non-systemd-based distro,
  and so used an incorrect method to manipulate the timezone. Tell it
  that it should use systemd.

The timezone list, and using the list to set the timezone, now work
properly. Note that the taskbar clock will only update to the correct
timezone on the next minute.
---
 pkgs/desktops/lxqt/lxqt-admin/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/desktops/lxqt/lxqt-admin/default.nix b/pkgs/desktops/lxqt/lxqt-admin/default.nix
index 12fca14d95bf..7d7679b4d2ee 100644
--- a/pkgs/desktops/lxqt/lxqt-admin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-admin/default.nix
@@ -11,6 +11,7 @@
   qtsvg,
   qttools,
   qtwayland,
+  tzdata,
   wrapQtAppsHook,
   gitUpdater,
 }:
@@ -42,12 +43,22 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
+  cmakeFlags = [
+    # fake finding of libsystemd; used to check if we are a systemd-based
+    # distro rather than actually being linked to
+    "-DLIBSYSTEMD_FOUND=TRUE"
+  ];
+
   postPatch = ''
     for f in lxqt-admin-{time,user}/CMakeLists.txt; do
       substituteInPlace $f --replace-fail \
         "\''${POLKITQT-1_POLICY_FILES_INSTALL_DIR}" \
         "$out/share/polkit-1/actions"
     done
+
+    # patch timezone database file location
+    substituteInPlace lxqt-admin-time/timeadmindialog.cpp \
+      --replace-fail "/usr/share/zoneinfo/zone.tab" "${tzdata}/share/zoneinfo/zone.tab"
   '';
 
   passthru.updateScript = gitUpdater { };
