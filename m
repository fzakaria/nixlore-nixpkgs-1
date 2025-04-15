From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdf4qt: fix build against Qt 6.9
Date: Tue, 15 Apr 2025 17:06:06 +0000
Message-ID: <398917.patch.56cc229427f2@nixpkgs.nixlore.dev>
In-Reply-To: <398917@nixpkgs.nixlore.dev>
References: <398917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398917/commits/56cc229427f24c396fa2ee6e50530286c41fd797
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdf4qt/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/pd/pdf4qt/package.nix b/pkgs/by-name/pd/pdf4qt/package.nix
index e12839032fbc..6e64e55eabcd 100644
--- a/pkgs/by-name/pd/pdf4qt/package.nix
+++ b/pkgs/by-name/pd/pdf4qt/package.nix
@@ -30,6 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
     ./find_lcms2_path.patch
   ];
 
+  # make calls to QString::arg compatible with Qt 6.9
+  # see https://doc-snapshots.qt.io/qt6-6.9/whatsnew69.html#new-features-in-qt-6-9
+  postPatch = ''
+    substituteInPlace Pdf4QtLibCore/sources/pdf{documentsanitizer,optimizer}.cpp \
+      --replace-fail \
+        '.arg(counter)' \
+        '.arg<PDFInteger>(counter)'
+    substituteInPlace Pdf4QtLibCore/sources/pdfoptimizer.cpp \
+      --replace-fail \
+        '.arg(bytesSaved)' \
+        '.arg<PDFInteger>(bytesSaved)'
+  '';
+
   nativeBuildInputs = [
     cmake
     pkg-config
