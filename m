From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] megatools: migrate to by-name
Date: Fri, 14 Jun 2024 18:01:14 +0000
Message-ID: <319867.patch.67c802bb1ebe@nixpkgs.nixlore.dev>
In-Reply-To: <319867@nixpkgs.nixlore.dev>
References: <319867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319867/commits/67c802bb1ebe2d805f2fe996940d64a13395dcf5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megatools/package.nix       | 51 +++++++++++++++++++++
 pkgs/tools/networking/megatools/default.nix | 51 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/me/megatools/package.nix
 delete mode 100644 pkgs/tools/networking/megatools/default.nix

diff --git a/pkgs/by-name/me/megatools/package.nix b/pkgs/by-name/me/megatools/package.nix
new file mode 100644
index 000000000000..2fbd7e88466b
--- /dev/null
+++ b/pkgs/by-name/me/megatools/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchgit
+, asciidoc
+, docbook_xml_dtd_45
+, docbook2x
+, libxml2
+, meson
+, ninja
+, pkg-config
+, curl
+, glib
+, fuse
+}:
+
+stdenv.mkDerivation rec {
+  pname = "megatools";
+  version = "1.11.0";
+
+  src = fetchgit {
+    url = "https://megous.com/git/megatools";
+    rev = version;
+    sha256 = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
+  };
+
+  nativeBuildInputs = [
+    asciidoc
+    docbook_xml_dtd_45
+    docbook2x
+    libxml2
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    glib
+  ] ++ lib.optionals stdenv.isLinux [ fuse ];
+
+  enableParallelBuilding = true;
+  strictDeps = true;
+
+  meta = with lib; {
+    description = "Command line client for Mega.co.nz";
+    homepage = "https://megatools.megous.com/";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ viric AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/tools/networking/megatools/default.nix b/pkgs/tools/networking/megatools/default.nix
deleted file mode 100644
index 2fbd7e88466b..000000000000
--- a/pkgs/tools/networking/megatools/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, stdenv
-, fetchgit
-, asciidoc
-, docbook_xml_dtd_45
-, docbook2x
-, libxml2
-, meson
-, ninja
-, pkg-config
-, curl
-, glib
-, fuse
-}:
-
-stdenv.mkDerivation rec {
-  pname = "megatools";
-  version = "1.11.0";
-
-  src = fetchgit {
-    url = "https://megous.com/git/megatools";
-    rev = version;
-    sha256 = "sha256-Q9hMJBQBenufubbmeAw8Q8w+Oo+UcZLWathKNDwTv3s=";
-  };
-
-  nativeBuildInputs = [
-    asciidoc
-    docbook_xml_dtd_45
-    docbook2x
-    libxml2
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    curl
-    glib
-  ] ++ lib.optionals stdenv.isLinux [ fuse ];
-
-  enableParallelBuilding = true;
-  strictDeps = true;
-
-  meta = with lib; {
-    description = "Command line client for Mega.co.nz";
-    homepage = "https://megatools.megous.com/";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ viric AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84cae899cd6d..c2a35e32ba05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10378,8 +10378,6 @@ with pkgs;
 
   megacli = callPackage ../tools/misc/megacli { };
 
-  megatools = callPackage ../tools/networking/megatools { };
-
   memo = callPackage ../applications/misc/memo { };
 
   mencal = callPackage ../applications/misc/mencal { } ;
