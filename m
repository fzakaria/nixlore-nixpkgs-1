From: "brandishcode" <brandishcode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ranger: enable video thumbnails by default
Date: Sat, 31 May 2025 14:52:55 +0000
Message-ID: <412683.patch.28322e8aea5c@nixpkgs.nixlore.dev>
In-Reply-To: <412683@nixpkgs.nixlore.dev>
References: <412683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412683/commits/28322e8aea5cf96f69331e6ccf16bb068d08a48d
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ranger/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
index ea93a73c13e2..f89b7f5c4316 100644
--- a/pkgs/by-name/ra/ranger/package.nix
+++ b/pkgs/by-name/ra/ranger/package.nix
@@ -7,11 +7,13 @@
   highlight,
   w3m,
   imagemagick,
+  ffmpegthumbnailer,
   imagePreviewSupport ? true,
   sixelPreviewSupport ? true,
   neoVimSupport ? true,
   improvedEncodingDetection ? true,
   rightToLeftTextSupport ? false,
+  videoThumbnailSupport ? true,
   unstableGitUpdater,
 }:
 
@@ -42,7 +44,8 @@ python3Packages.buildPythonApplication {
     ++ lib.optionals sixelPreviewSupport [ imagemagick ]
     ++ lib.optionals neoVimSupport [ python3Packages.pynvim ]
     ++ lib.optionals improvedEncodingDetection [ python3Packages.chardet ]
-    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ];
+    ++ lib.optionals rightToLeftTextSupport [ python3Packages.python-bidi ]
+    ++ lib.optionals videoThumbnailSupport [ ffmpegthumbnailer ];
 
   preConfigure =
     ''
@@ -66,6 +69,13 @@ python3Packages.buildPythonApplication {
       # give image previews out of the box when building with w3m
       substituteInPlace ranger/config/rc.conf \
         --replace "set preview_images false" "set preview_images true"
+    ''
+    + lib.optionalString videoThumbnailSupport ''
+      substituteInPlace ranger/data/scope.sh \
+        --replace-fail "# video/*)" "video/*)" \
+        --replace-fail "#     ffmpegthumbnailer -i \"\''${FILE_PATH}\" -o \"\''${IMAGE_CACHE_PATH}\" -s 0 && exit 6" \
+            '    ffmpegthumbnailer -i "''${FILE_PATH}" -o "''${IMAGE_CACHE_PATH}" -s 0 && exit 6
+                  exit 1;;'
     '';
 
   passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
