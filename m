From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] itstool: move to by-name
Date: Fri, 13 Sep 2024 10:37:19 +0000
Message-ID: <341556.patch.881ec08a288b@nixpkgs.nixlore.dev>
In-Reply-To: <341556@nixpkgs.nixlore.dev>
References: <341556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341556/commits/881ec08a288be3768f843f8775c14be12879f169
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itstool/package.nix           | 45 +++++++++++++++++++
 .../tools/misc/itstool/default.nix            | 45 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/it/itstool/package.nix
 delete mode 100644 pkgs/development/tools/misc/itstool/default.nix

diff --git a/pkgs/by-name/it/itstool/package.nix b/pkgs/by-name/it/itstool/package.nix
new file mode 100644
index 000000000000..5beb81cc28c6
--- /dev/null
+++ b/pkgs/by-name/it/itstool/package.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, lib
+, fetchurl
+, buildPackages
+, python3
+, versionCheckHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "itstool";
+  version = "2.0.7";
+
+  src = fetchurl {
+    url = "http://files.itstool.org/${pname}/${pname}-${version}.tar.bz2";
+    hash = "sha256-a5p80poSu5VZj1dQ6HY87niDahogf4W3TYsydbJ+h8o=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    buildPackages.python3
+    buildPackages.python3.pkgs.libxml2
+    python3.pkgs.wrapPython
+  ];
+
+  pythonPath = [
+    python3.pkgs.libxml2
+  ];
+
+  postFixup = ''
+    wrapPythonPrograms
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    homepage = "https://itstool.org/";
+    description = "XML to PO and back again";
+    mainProgram = "itstool";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/tools/misc/itstool/default.nix b/pkgs/development/tools/misc/itstool/default.nix
deleted file mode 100644
index 5beb81cc28c6..000000000000
--- a/pkgs/development/tools/misc/itstool/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, buildPackages
-, python3
-, versionCheckHook
-}:
-
-stdenv.mkDerivation rec {
-  pname = "itstool";
-  version = "2.0.7";
-
-  src = fetchurl {
-    url = "http://files.itstool.org/${pname}/${pname}-${version}.tar.bz2";
-    hash = "sha256-a5p80poSu5VZj1dQ6HY87niDahogf4W3TYsydbJ+h8o=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    buildPackages.python3
-    buildPackages.python3.pkgs.libxml2
-    python3.pkgs.wrapPython
-  ];
-
-  pythonPath = [
-    python3.pkgs.libxml2
-  ];
-
-  postFixup = ''
-    wrapPythonPrograms
-  '';
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  doInstallCheck = true;
-
-  meta = {
-    homepage = "https://itstool.org/";
-    description = "XML to PO and back again";
-    mainProgram = "itstool";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a90940e27094..84303b22769e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18228,8 +18228,6 @@ with pkgs;
 
   iozone = callPackage ../development/tools/misc/iozone { };
 
-  itstool = callPackage ../development/tools/misc/itstool { };
-
   jacoco = callPackage ../development/tools/analysis/jacoco { };
 
   jake = callPackage ../development/tools/jake { };
