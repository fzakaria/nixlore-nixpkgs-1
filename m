From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] vcprompt: move to pkgs/by-name
Date: Sun, 05 Jan 2025 18:12:11 +0000
Message-ID: <371209.patch.bc6541114d2f@nixpkgs.nixlore.dev>
In-Reply-To: <371209@nixpkgs.nixlore.dev>
References: <371209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371209/commits/bc6541114d2fa114f2bb171e0fa4d434a79190f9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/vcprompt/default.nix   | 43 -------------------
 pkgs/by-name/vc/vcprompt/package.nix          | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 43 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/version-management/vcprompt/default.nix
 create mode 100644 pkgs/by-name/vc/vcprompt/package.nix

diff --git a/pkgs/applications/version-management/vcprompt/default.nix b/pkgs/applications/version-management/vcprompt/default.nix
deleted file mode 100644
index e78c6d5bcaa0..000000000000
--- a/pkgs/applications/version-management/vcprompt/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchhg,
-  autoconf,
-  sqlite,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vcprompt";
-  version = "1.2.1";
-
-  src = fetchhg {
-    url = "http://hg.gerg.ca/vcprompt/";
-    rev = version;
-    sha256 = "03xqvp6bfl98bpacrw4n82qv9cw6a4fxci802s3vrygas989v1kj";
-  };
-
-  buildInputs = [
-    sqlite
-    autoconf
-  ];
-
-  preConfigure = ''
-    autoconf
-  '';
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-  ];
-
-  meta = with lib; {
-    description = ''
-      A little C program that prints a short string with barebones information
-      about the current working directory for various version control systems
-    '';
-    homepage = "http://hg.gerg.ca/vcprompt";
-    maintainers = [ ];
-    platforms = with platforms; linux ++ darwin;
-    license = licenses.gpl2Plus;
-    mainProgram = "vcprompt";
-  };
-}
diff --git a/pkgs/by-name/vc/vcprompt/package.nix b/pkgs/by-name/vc/vcprompt/package.nix
new file mode 100644
index 000000000000..e78c6d5bcaa0
--- /dev/null
+++ b/pkgs/by-name/vc/vcprompt/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchhg,
+  autoconf,
+  sqlite,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "vcprompt";
+  version = "1.2.1";
+
+  src = fetchhg {
+    url = "http://hg.gerg.ca/vcprompt/";
+    rev = version;
+    sha256 = "03xqvp6bfl98bpacrw4n82qv9cw6a4fxci802s3vrygas989v1kj";
+  };
+
+  buildInputs = [
+    sqlite
+    autoconf
+  ];
+
+  preConfigure = ''
+    autoconf
+  '';
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+  ];
+
+  meta = with lib; {
+    description = ''
+      A little C program that prints a short string with barebones information
+      about the current working directory for various version control systems
+    '';
+    homepage = "http://hg.gerg.ca/vcprompt";
+    maintainers = [ ];
+    platforms = with platforms; linux ++ darwin;
+    license = licenses.gpl2Plus;
+    mainProgram = "vcprompt";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e9c20f5904ff..4901018ce7c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15576,10 +15576,6 @@ with pkgs;
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
-  vcprompt = callPackage ../applications/version-management/vcprompt {
-    autoconf = buildPackages.autoconf269;
-  };
-
   vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
 
   vengi-tools = darwin.apple_sdk_11_0.callPackage ../applications/graphics/vengi-tools {
