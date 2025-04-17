From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.itinerary: make compatible with Qt 6.9
Date: Thu, 17 Apr 2025 15:35:13 +0000
Message-ID: <399503.patch.6e994a408789@nixpkgs.nixlore.dev>
In-Reply-To: <399503@nixpkgs.nixlore.dev>
References: <399503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399503/commits/6e994a40878922ad59a538d4bee2a51af3d832b2
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/itinerary/default.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/gear/itinerary/default.nix b/pkgs/kde/gear/itinerary/default.nix
index 0b2292a2ada3..f2be7fc08278 100644
--- a/pkgs/kde/gear/itinerary/default.nix
+++ b/pkgs/kde/gear/itinerary/default.nix
@@ -1,5 +1,6 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   pkg-config,
   qtlocation,
   qtpositioning,
@@ -9,8 +10,31 @@
 mkKdeDerivation {
   pname = "itinerary";
 
-  # FIXME: this should really be fixed at ECM level somehow
-  patches = [ ./optional-runtime-dependencies.patch ];
+  patches = [
+    # FIXME: this should really be fixed at ECM level somehow
+    ./optional-runtime-dependencies.patch
+    # make compatible with Qt 6.9 (QTBUG-98101)
+    (fetchpatch {
+      name = "Make-code-work-with-Qt-6.9-too.patch";
+      url = "https://invent.kde.org/pim/itinerary/-/commit/4ac22f865b0577f0a11440417e416670231cf9dd.patch";
+      hash = "sha256-JiDuGD71g0xtGolbP2NrXIW0owjJy5JeguGFwbLFAys=";
+    })
+  ];
+
+  # make compatible with Qt 6.9 (QTBUG-98101)
+  postPatch = ''
+    substituteInPlace src/app/PassPage.qml \
+      --replace-fail \
+        'import Qt.labs.qmlmodels as Models' \
+        'import Qt.labs.qmlmodels
+    import QtQml.Models' \
+      --replace-fail \
+        'Models.DelegateChoice' \
+        'DelegateChoice' \
+      --replace-fail \
+        'Models.DelegateChooser' \
+        'DelegateChooser'
+  '';
 
   extraNativeBuildInputs = [
     pkg-config
