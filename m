From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bulk-extractor_1: init at 1.6.0
Date: Fri, 26 Jan 2024 06:43:46 +0000
Message-ID: <283930.patch.7156e2cdd438@nixpkgs.nixlore.dev>
In-Reply-To: <283930@nixpkgs.nixlore.dev>
References: <283930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283930/commits/7156e2cdd4387c08b1f2a60975bd931ffb7285a6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulk-extractor/common.nix  | 27 ++++++++++
 pkgs/by-name/bu/bulk-extractor/package.nix | 25 +---------
 pkgs/by-name/bu/bulk-extractor/v1.nix      | 57 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 +
 4 files changed, 87 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/bu/bulk-extractor/common.nix
 create mode 100644 pkgs/by-name/bu/bulk-extractor/v1.nix

diff --git a/pkgs/by-name/bu/bulk-extractor/common.nix b/pkgs/by-name/bu/bulk-extractor/common.nix
new file mode 100644
index 000000000000..2412760047f6
--- /dev/null
+++ b/pkgs/by-name/bu/bulk-extractor/common.nix
@@ -0,0 +1,27 @@
+{ lib, finalAttrs }:
+{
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
+}
diff --git a/pkgs/by-name/bu/bulk-extractor/package.nix b/pkgs/by-name/bu/bulk-extractor/package.nix
index 1c2027ea5381..42ea4902447c 100644
--- a/pkgs/by-name/bu/bulk-extractor/package.nix
+++ b/pkgs/by-name/bu/bulk-extractor/package.nix
@@ -52,28 +52,5 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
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
+  inherit (import ./common.nix { inherit lib finalAttrs; }) meta;
 })
diff --git a/pkgs/by-name/bu/bulk-extractor/v1.nix b/pkgs/by-name/bu/bulk-extractor/v1.nix
new file mode 100644
index 000000000000..aa59f33c8381
--- /dev/null
+++ b/pkgs/by-name/bu/bulk-extractor/v1.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+
+, exiv2
+, flex
+, git
+, json_c
+, libewf
+, libxml2
+, openssl
+, sqlite
+, tre
+, zlib
+
+, withBEViewer ? true
+, jdk
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bulk_extractor";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "simsong";
+    repo = "bulk_extractor";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-w09dEBoZ4nEdKgeDbEdwB2tBeblplxKWyHbKGcFsTtk=";
+    fetchSubmodules = true;
+  };
+
+  enableParallelBuilding = true;
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [
+    exiv2
+    flex
+    git
+    json_c
+    libewf
+    libxml2
+    openssl
+    sqlite
+    tre
+    zlib
+  ]
+  ++ lib.optionals withBEViewer [
+    jdk
+  ];
+
+  postInstall = lib.optionalString withBEViewer ''
+    substituteInPlace $out/bin/BEViewer \
+      --replace 'java' "${jdk}/bin/java"
+  '';
+
+  inherit (import ./common.nix { inherit lib finalAttrs; }) meta;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d895297e963..a97e1048d094 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4879,6 +4879,8 @@ with pkgs;
 
   ydotool = callPackage ../tools/wayland/ydotool { };
 
+  bulk-extractor_1 = callPackage ../by-name/bu/bulk-extractor/v1.nix { };
+
   cambalache = callPackage ../development/tools/cambalache { };
 
   cambrinary = python3Packages.callPackage ../applications/misc/cambrinary { };
