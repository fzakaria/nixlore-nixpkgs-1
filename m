From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kquickimageedit: 0.3.0 -> 0.5.1
Date: Sat, 03 May 2025 00:50:19 +0000
Message-ID: <403789.patch.95f9536e3026@nixpkgs.nixlore.dev>
In-Reply-To: <403789@nixpkgs.nixlore.dev>
References: <403789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403789/commits/95f9536e3026f9c29143ef74a5503bf5ee4359c9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://invent.kde.org/libraries/kquickimageeditor/-/compare/v0.3.0...v0.5.1
---
 .../libraries/kquickimageedit/default.nix     | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
index 358105ed2c1b..4c9850dbff73 100644
--- a/pkgs/development/libraries/kquickimageedit/default.nix
+++ b/pkgs/development/libraries/kquickimageedit/default.nix
@@ -2,36 +2,39 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  extra-cmake-modules,
   qtbase,
   qtdeclarative,
+  kdePackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kquickimageeditor";
-  version = "0.3.0";
+  version = "0.5.1";
 
   src = fetchFromGitLab {
     domain = "invent.kde.org";
     owner = "libraries";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-+BByt07HMb4u6j9bVZqkUPvyRaElKvJ2MjKlPakL87E=";
+    repo = "kquickimageeditor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8TJBg42E9lNbLpihjtc5Z/drmmSGQmic8yO45yxSNQ4=";
   };
 
-  nativeBuildInputs = [ extra-cmake-modules ];
+  nativeBuildInputs = [ kdePackages.extra-cmake-modules ];
+
   buildInputs = [
     qtbase
     qtdeclarative
   ];
+
   cmakeFlags = [ "-DQT_MAJOR_VERSION=${lib.versions.major qtbase.version}" ];
+
   dontWrapQtApps = true;
 
-  meta = with lib; {
+  meta = {
     description = "Set of QtQuick components providing basic image editing capabilities";
     homepage = "https://invent.kde.org/libraries/kquickimageeditor";
-    license = licenses.lgpl21Plus;
-    platforms = platforms.unix;
-    badPlatforms = platforms.darwin;
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.darwin;
   };
-}
+})
