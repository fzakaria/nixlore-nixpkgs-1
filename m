From: "RAVENz46" <ono-so-200046@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] szyszka: Add desktop icon
Date: Tue, 09 Jul 2024 12:46:10 +0000
Message-ID: <325831.patch.dbad97cfa1f1@nixpkgs.nixlore.dev>
In-Reply-To: <325831@nixpkgs.nixlore.dev>
References: <325831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325831/commits/dbad97cfa1f1b5c714a1d5b93f2536dfd96551e7
X-GitHub-Login: RAVENz46
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

szyszka: resolve review

szyszka: Fix
---
 pkgs/tools/misc/szyszka/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/tools/misc/szyszka/default.nix b/pkgs/tools/misc/szyszka/default.nix
index b1e68b327b24..980b37a910df 100644
--- a/pkgs/tools/misc/szyszka/default.nix
+++ b/pkgs/tools/misc/szyszka/default.nix
@@ -42,6 +42,18 @@ rustPlatform.buildRustPackage rec {
     Foundation
   ]);
 
+  postInstall = ''
+    install -m 444 \
+        -D data/com.github.qarmin.szyszka.desktop \
+        -t $out/share/applications
+    install -m 444 \
+        -D data/com.github.qarmin.szyszka.metainfo.xml \
+        -t $out/share/metainfo
+    install -m 444 \
+        -D data/icons/com.github.qarmin.szyszka.svg \
+        -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   meta = with lib; {
     description = "Simple but powerful and fast bulk file renamer";
     homepage = "https://github.com/qarmin/szyszka";
