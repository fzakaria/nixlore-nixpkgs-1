From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beedii: add updateScript to clarify ignored versions
Date: Tue, 22 Apr 2025 12:31:16 +0000
Message-ID: <400832.patch.b754c991b9ac@nixpkgs.nixlore.dev>
In-Reply-To: <400832@nixpkgs.nixlore.dev>
References: <400832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400832/commits/b754c991b9ac9ca0eac8bb2a1a41749b2483ba30
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beedii/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beedii/package.nix b/pkgs/by-name/be/beedii/package.nix
index 3a21a13296aa..621f7f206c7d 100644
--- a/pkgs/by-name/be/beedii/package.nix
+++ b/pkgs/by-name/be/beedii/package.nix
@@ -2,13 +2,11 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  gitUpdater,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "beedii";
-
-  # 1.2.0 does not include font files.
-  # https://github.com/webkul/beedii/issues/1
   version = "1.0.0";
 
   src = fetchzip {
@@ -25,6 +23,15 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/webkul/beedii";
+    rev-prefix = "v";
+
+    # This version does not include font files in the released assets.
+    # https://github.com/webkul/beedii/issues/1
+    ignoredVersions = "^1\.2\.0$";
+  };
+
   meta = {
     description = "Free Hand Drawn Emoji Font";
     homepage = "https://github.com/webkul/beedii";
