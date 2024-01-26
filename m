From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bulk-extractor: fix directory and package name
Date: Fri, 26 Jan 2024 06:43:44 +0000
Message-ID: <283930.patch.87efacc41405@nixpkgs.nixlore.dev>
In-Reply-To: <283930@nixpkgs.nixlore.dev>
References: <283930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283930/commits/87efacc4140562ca012f2f8f4952af7b81a9b4d2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk-extractor/package.nix | 62 ++++++++++++++++++++++
 pkgs/by-name/bu/bulk_extractor/package.nix | 62 ----------------------
 2 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/bu/bulk-extractor/package.nix
 delete mode 100644 pkgs/by-name/bu/bulk_extractor/package.nix

diff --git a/pkgs/by-name/bu/bulk-extractor/package.nix b/pkgs/by-name/bu/bulk-extractor/package.nix
new file mode 100644
index 000000000000..d15f4eaeedb1
--- /dev/null
+++ b/pkgs/by-name/bu/bulk-extractor/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, exiv2
+, flex
+, libewf
+, libxml2
+, openssl
+, tre
+, zlib
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bulk_extractor";
+  version = "2.0.6";
+
+  src = fetchFromGitHub {
+    owner = "simsong";
+    repo = "bulk_extractor";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-LNdRN4pEA0rVEyKiBKGJgTKA4veVvsuP3ufiolHTk/s=";
+    fetchSubmodules = true;
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [
+    exiv2
+    flex
+    libewf
+    libxml2
+    openssl
+    tre
+    zlib
+  ];
+
+  meta = with lib; {
+    description = "A digital forensics tool for extracting information from file systems";
+    longDescription = ''
+      bulk_extractor is a C++ program that scans a disk image, a file, or a
+      directory of files and extracts useful information without parsing
+      the file system or file system structures. The results are stored in
+      feature files that can be easily inspected, parsed, or processed with
+      automated tools.
+    '';
+    mainProgram = "bulk_extractor";
+    homepage = "https://github.com/simsong/bulk_extractor";
+    downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
+    changelog = "https://github.com/simsong/bulk_extractor/blob/${finalAttrs.src.rev}/ChangeLog";
+    maintainers = with maintainers; [ d3vil0p3r ];
+    platforms = with platforms; unix ++ windows;
+    license = with licenses; [
+      mit
+      cpl10
+      gpl3Only
+      lgpl21Only
+      lgpl3Only
+      licenses.openssl
+    ];
+  };
+})
diff --git a/pkgs/by-name/bu/bulk_extractor/package.nix b/pkgs/by-name/bu/bulk_extractor/package.nix
deleted file mode 100644
index d15f4eaeedb1..000000000000
--- a/pkgs/by-name/bu/bulk_extractor/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, exiv2
-, flex
-, libewf
-, libxml2
-, openssl
-, tre
-, zlib
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bulk_extractor";
-  version = "2.0.6";
-
-  src = fetchFromGitHub {
-    owner = "simsong";
-    repo = "bulk_extractor";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-LNdRN4pEA0rVEyKiBKGJgTKA4veVvsuP3ufiolHTk/s=";
-    fetchSubmodules = true;
-  };
-
-  enableParallelBuilding = true;
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [
-    exiv2
-    flex
-    libewf
-    libxml2
-    openssl
-    tre
-    zlib
-  ];
-
-  meta = with lib; {
-    description = "A digital forensics tool for extracting information from file systems";
-    longDescription = ''
-      bulk_extractor is a C++ program that scans a disk image, a file, or a
-      directory of files and extracts useful information without parsing
-      the file system or file system structures. The results are stored in
-      feature files that can be easily inspected, parsed, or processed with
-      automated tools.
-    '';
-    mainProgram = "bulk_extractor";
-    homepage = "https://github.com/simsong/bulk_extractor";
-    downloadPage = "http://downloads.digitalcorpora.org/downloads/bulk_extractor/";
-    changelog = "https://github.com/simsong/bulk_extractor/blob/${finalAttrs.src.rev}/ChangeLog";
-    maintainers = with maintainers; [ d3vil0p3r ];
-    platforms = with platforms; unix ++ windows;
-    license = with licenses; [
-      mit
-      cpl10
-      gpl3Only
-      lgpl21Only
-      lgpl3Only
-      licenses.openssl
-    ];
-  };
-})
