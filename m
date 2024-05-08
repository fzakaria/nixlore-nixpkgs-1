From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coost: migrate to by-name
Date: Wed, 08 May 2024 22:33:21 +0000
Message-ID: <310221.patch.1b448e33fe12@nixpkgs.nixlore.dev>
In-Reply-To: <310221@nixpkgs.nixlore.dev>
References: <310221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310221/commits/1b448e33fe127e50b9cb77de403088964f8c05f4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coost/package.nix            | 47 ++++++++++++++++++++
 pkgs/development/libraries/coost/default.nix | 46 -------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/co/coost/package.nix
 delete mode 100644 pkgs/development/libraries/coost/default.nix

diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
new file mode 100644
index 000000000000..648d0f9f4db3
--- /dev/null
+++ b/pkgs/by-name/co/coost/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  curl,
+  openssl,
+  gitUpdater,
+  withCurl ? true,
+  withOpenSSL ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coost";
+  version = "3.0.2";
+
+  src = fetchFromGitHub {
+    owner = "idealvin";
+    repo = "coost";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-HbMenAL/UWsqQ1o7cMeWfwXkLh4GxIKV7iuZQD3hDA8=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/coost.pc.in \
+      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
+      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = lib.optional withCurl curl ++ lib.optional withOpenSSL openssl;
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+  ] ++ lib.optional withCurl "-DWITH_LIBCURL=ON" ++ lib.optional withOpenSSL "-DWITH_OPENSSL=ON";
+
+  outputs = [ "out" "dev" ];
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "A tiny boost library in C++11";
+    homepage = "https://github.com/idealvin/coost";
+    license = licenses.mit;
+    maintainers = [ maintainers.sigmanificient ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/coost/default.nix b/pkgs/development/libraries/coost/default.nix
deleted file mode 100644
index aee602c48aa8..000000000000
--- a/pkgs/development/libraries/coost/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  curl,
-  openssl,
-  gitUpdater,
-  withCurl ? true,
-  withOpenSSL ? true,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "coost";
-  version = "3.0.2";
-
-  src = fetchFromGitHub {
-    owner = "idealvin";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-HbMenAL/UWsqQ1o7cMeWfwXkLh4GxIKV7iuZQD3hDA8=";
-  };
-
-  postPatch = ''
-    substituteInPlace cmake/coost.pc.in \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@ \
-  '';
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = lib.optional withCurl curl ++ lib.optional withOpenSSL openssl;
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-  ] ++ lib.optional withCurl "-DWITH_LIBCURL=ON" ++ lib.optional withOpenSSL "-DWITH_OPENSSL=ON";
-
-  passthru.updateScript = gitUpdater { };
-
-  meta = with lib; {
-    description = "A tiny boost library in C++11";
-    homepage = "https://github.com/idealvin/coost";
-    license = licenses.mit;
-    maintainers = [ maintainers.sigmanificient ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a38897c6125b..9340be778bbb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -542,8 +542,6 @@ with pkgs;
 
   coolercontrol = recurseIntoAttrs (callPackage ../applications/system/coolercontrol { });
 
-  coost = callPackage ../development/libraries/coost { };
-
   confetty = callPackage ../applications/misc/confetty { };
 
   confy = callPackage ../applications/misc/confy { };
