From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter.buildFlutterApplication: remove extraPackageConfigSetup
Date: Sun, 06 Jul 2025 19:46:36 +0000
Message-ID: <423010.patch.9feecae0fd2d@nixpkgs.nixlore.dev>
In-Reply-To: <423010@nixpkgs.nixlore.dev>
References: <423010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423010/commits/9feecae0fd2d1e47f4028121ded1999a2aa5c3d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/build-flutter-application.nix   | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
index e241afb20809..e5296f916845 100644
--- a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -110,21 +110,6 @@ let
               fi
             '';
         };
-
-        extraPackageConfigSetup = ''
-          # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
-          if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
-            export TEMP_PACKAGES=$(mktemp)
-            '${jq}/bin/jq' '.packages |= . + [{
-              name: "flutter_gen",
-              rootUri: "flutter_gen",
-              languageVersion: "2.12",
-            }]' "$out" > "$TEMP_PACKAGES"
-            cp "$TEMP_PACKAGES" "$out"
-            rm "$TEMP_PACKAGES"
-            unset TEMP_PACKAGES
-          fi
-        '';
       };
 
       linux = universal // {
