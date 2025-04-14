From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded-{13,14}: fix info file causing rebuild error
Date: Mon, 14 Apr 2025 16:59:22 +0000
Message-ID: <398615.patch.771daa9bf5c0@nixpkgs.nixlore.dev>
In-Reply-To: <398615@nixpkgs.nixlore.dev>
References: <398615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398615/commits/771daa9bf5c042851340f84bb8fc655bcae6944d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/363902
---
 pkgs/by-name/gc/gcc-arm-embedded-13/info-fix.patch | 12 ++++++++++++
 pkgs/by-name/gc/gcc-arm-embedded-13/package.nix    |  6 ++++++
 pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch | 12 ++++++++++++
 pkgs/by-name/gc/gcc-arm-embedded-14/package.nix    |  6 ++++++
 4 files changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcc-arm-embedded-13/info-fix.patch
 create mode 100644 pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/info-fix.patch b/pkgs/by-name/gc/gcc-arm-embedded-13/info-fix.patch
new file mode 100644
index 000000000000..5304fcc73002
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/info-fix.patch
@@ -0,0 +1,12 @@
+--- a/share/info/porting.info
++++ b/share/info/porting.info
+@@ -16,9 +16,7 @@ a permission notice identical to this one.
+ manual into another language, under the above conditions for modified
+ versions.
+ START-INFO-DIR-ENTRY
+-START-INFO-DIR-ENTRY
+ * Embed with GNU: (porting-).         Embed with GNU
+-END-INFO-DIR-ENTRY
+ END-INFO-DIR-ENTRY
+ 
+    Copyright (C) 1993, 1994, 1995 Cygnus Support
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
index 2fc5c091f53d..910f095a6763 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-13/package.nix
@@ -32,6 +32,12 @@ stdenv.mkDerivation rec {
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
+  patches = [
+    # fix double entry in share/info/porting.info
+    # https://github.com/NixOS/nixpkgs/issues/363902
+    ./info-fix.patch
+  ];
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch b/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch
new file mode 100644
index 000000000000..5304fcc73002
--- /dev/null
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/info-fix.patch
@@ -0,0 +1,12 @@
+--- a/share/info/porting.info
++++ b/share/info/porting.info
+@@ -16,9 +16,7 @@ a permission notice identical to this one.
+ manual into another language, under the above conditions for modified
+ versions.
+ START-INFO-DIR-ENTRY
+-START-INFO-DIR-ENTRY
+ * Embed with GNU: (porting-).         Embed with GNU
+-END-INFO-DIR-ENTRY
+ END-INFO-DIR-ENTRY
+ 
+    Copyright (C) 1993, 1994, 1995 Cygnus Support
diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
index b18edddb55d4..757969b43095 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
@@ -34,6 +34,12 @@ stdenv.mkDerivation rec {
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
 
+  patches = [
+    # fix double entry in share/info/porting.info
+    # https://github.com/NixOS/nixpkgs/issues/363902
+    ./info-fix.patch
+  ];
+
   dontConfigure = true;
   dontBuild = true;
   dontPatchELF = true;
