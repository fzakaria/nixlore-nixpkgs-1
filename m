From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] flutter.buildFlutterApplication: Don't assume jq and yq are available in extraPackageConfigSetup
Date: Wed, 25 Oct 2023 13:49:43 +0000
Message-ID: <263345.patch.f057034d6a7f@nixpkgs.nixlore.dev>
In-Reply-To: <263345@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345/commits/f057034d6a7fc4739e6c1a66b7ced248170296f4
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
index 2dc37e5b0027..b51b3023b6eb 100644
--- a/pkgs/build-support/flutter/default.nix
+++ b/pkgs/build-support/flutter/default.nix
@@ -70,8 +70,8 @@
 
   extraPackageConfigSetup = ''
     # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
-    if [ "$(yq '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
-      jq '.packages |= . + [{
+    if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
+      '${jq}/bin/jq' '.packages |= . + [{
         name: "flutter_gen",
         rootUri: "flutter_gen",
         languageVersion: "2.12",
