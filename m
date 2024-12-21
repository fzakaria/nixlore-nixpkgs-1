From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rssguard: 4.5.3 -> 4.8.1
Date: Sat, 21 Dec 2024 22:19:28 +0000
Message-ID: <367224.patch.46655f7ca230@nixpkgs.nixlore.dev>
In-Reply-To: <367224@nixpkgs.nixlore.dev>
References: <367224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367224/commits/46655f7ca2305c0300c6126844246a4883dedd04
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/default.nix          | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index c65188fc4e0f..4a4ecd52c73e 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -3,33 +3,35 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  qtwebengine,
-  qttools,
-  wrapGAppsHook3,
-  wrapQtAppsHook,
+  kdePackages,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation rec {
   pname = "rssguard";
-  version = "4.5.3";
+  version = "4.8.1";
 
   src = fetchFromGitHub {
     owner = "martinrotter";
     repo = pname;
     tag = version;
-    sha256 = "sha256-eF0jPT0gQnnBWu9IKfY0DwMwotL3IEjovqnQqx9v2NA=";
+    sha256 = "sha256-qWxcjGl4EaLXZ0q6RVy+IKyBcqlx/yYojlGivSXy5Io=";
   };
 
   buildInputs = [
-    qtwebengine
-    qttools
+    kdePackages.qtwebengine
+    kdePackages.qttools
+    kdePackages.mpvqt
+    kdePackages.full
   ];
   nativeBuildInputs = [
     cmake
-    wrapGAppsHook3
-    wrapQtAppsHook
+    wrapGAppsHook4
+    kdePackages.wrapQtAppsHook
+  ];
+  cmakeFlags = with lib; [
+    (cmakeFeature "CMAKE_BUILD_TYPE" "\"Release\"")
   ];
-  qmakeFlags = [ "CONFIG+=release" ];
 
   meta = with lib; {
     description = "Simple RSS/Atom feed reader with online synchronization";
