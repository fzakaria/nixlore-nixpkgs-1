From: "Frank Lanitz" <frank@frank.uvena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] homebank: move to pkgs/by-name
Date: Wed, 11 Sep 2024 19:18:31 +0000
Message-ID: <341236.patch.3c59a7e43fe7@nixpkgs.nixlore.dev>
In-Reply-To: <341236@nixpkgs.nixlore.dev>
References: <341236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341236/commits/3c59a7e43fe7e2ac4afd51e9e0befdacbdb06451
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/homebank/default.nix | 23 -------------------
 pkgs/by-name/ho/homebank/package.nix          | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ----
 3 files changed, 23 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/applications/office/homebank/default.nix
 create mode 100644 pkgs/by-name/ho/homebank/package.nix

diff --git a/pkgs/applications/office/homebank/default.nix b/pkgs/applications/office/homebank/default.nix
deleted file mode 100644
index ef61bb15c301..000000000000
--- a/pkgs/applications/office/homebank/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ fetchurl, lib, stdenv, gtk, pkg-config, libofx, intltool, wrapGAppsHook3
-, libsoup_3, adwaita-icon-theme }:
-
-stdenv.mkDerivation rec {
-  pname = "homebank";
-  version = "5.8.2";
-  src = fetchurl {
-    url = "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
-    hash = "sha256-1CpForKKHXp6le8vVlObm22VTh2LqQlI9Qk4bwlzfLA=";
-  };
-
-  nativeBuildInputs = [ pkg-config wrapGAppsHook3 intltool ];
-  buildInputs = [ gtk libofx libsoup_3 adwaita-icon-theme];
-
-  meta = with lib; {
-    description = "Free, easy, personal accounting for everyone";
-    mainProgram = "homebank";
-    homepage = "https://www.gethomebank.org";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ pSub frlan ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/ho/homebank/package.nix b/pkgs/by-name/ho/homebank/package.nix
new file mode 100644
index 000000000000..38ed47bb0b69
--- /dev/null
+++ b/pkgs/by-name/ho/homebank/package.nix
@@ -0,0 +1,23 @@
+{ fetchurl, lib, stdenv, gtk3, pkg-config, libofx, intltool, wrapGAppsHook3
+, libsoup_3, adwaita-icon-theme }:
+
+stdenv.mkDerivation rec {
+  pname = "homebank";
+  version = "5.8.2";
+  src = fetchurl {
+    url = "https://www.gethomebank.org/public/sources/homebank-${version}.tar.gz";
+    hash = "sha256-1CpForKKHXp6le8vVlObm22VTh2LqQlI9Qk4bwlzfLA=";
+  };
+
+  nativeBuildInputs = [ pkg-config wrapGAppsHook3 intltool ];
+  buildInputs = [ gtk3 libofx libsoup_3 adwaita-icon-theme];
+
+  meta = with lib; {
+    description = "Free, easy, personal accounting for everyone";
+    mainProgram = "homebank";
+    homepage = "https://www.gethomebank.org";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ pSub frlan ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c4d82f04ae2..d5d3b291e597 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30187,10 +30187,6 @@ with pkgs;
 
   hmm = callPackage ../applications/misc/hmm { };
 
-  homebank = callPackage ../applications/office/homebank {
-    gtk = gtk3;
-  };
-
   hollywood = callPackage ../applications/misc/hollywood {
     inherit (python3Packages) pygments;
   };
