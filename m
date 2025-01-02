From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rssguard: 4.5.3 -> 4.8.1
Date: Thu, 02 Jan 2025 21:55:07 +0000
Message-ID: <370389.patch.3a2392614432@nixpkgs.nixlore.dev>
In-Reply-To: <370389@nixpkgs.nixlore.dev>
References: <370389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370389/commits/3a2392614432d1a63240424bc28973e0526b56bb
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../feedreaders/rssguard/default.nix          | 25 +++++++++++--------
 1 file changed, 14 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/feedreaders/rssguard/default.nix b/pkgs/applications/networking/feedreaders/rssguard/default.nix
index 795a252ef043..4ad3f4950003 100644
--- a/pkgs/applications/networking/feedreaders/rssguard/default.nix
+++ b/pkgs/applications/networking/feedreaders/rssguard/default.nix
@@ -3,33 +3,36 @@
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
     rev = "refs/tags/${version}";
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
   ];
-  qmakeFlags = [ "CONFIG+=release" ];
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=\"Release\""
+  ];
+  # qmakeFlags = [ "CONFIG+=release" ];
 
   meta = with lib; {
     description = "Simple RSS/Atom feed reader with online synchronization";
