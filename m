From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgit2: introduce new attribute for 1.8 version
Date: Sat, 10 Aug 2024 11:52:06 +0000
Message-ID: <333660.patch.385326a110d6@nixpkgs.nixlore.dev>
In-Reply-To: <333660@nixpkgs.nixlore.dev>
References: <333660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333660/commits/385326a110d64af2447f05445d382448eb1d888f
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgit2/1-7-2.nix  |  5 ++
 pkgs/development/libraries/libgit2/1-8-1.nix  |  5 ++
 .../libraries/libgit2/build-version.nix       | 85 +++++++++++++++++++
 .../development/libraries/libgit2/default.nix | 83 ------------------
 pkgs/top-level/all-packages.nix               |  8 +-
 5 files changed, 102 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/development/libraries/libgit2/1-7-2.nix
 create mode 100644 pkgs/development/libraries/libgit2/1-8-1.nix
 create mode 100644 pkgs/development/libraries/libgit2/build-version.nix
 delete mode 100644 pkgs/development/libraries/libgit2/default.nix

diff --git a/pkgs/development/libraries/libgit2/1-7-2.nix b/pkgs/development/libraries/libgit2/1-7-2.nix
new file mode 100644
index 000000000000..397e9dccb006
--- /dev/null
+++ b/pkgs/development/libraries/libgit2/1-7-2.nix
@@ -0,0 +1,5 @@
+(import ./build-version.nix) {
+  # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
+  version = "1.7.2";
+  hash = "sha256-fVPY/byE2/rxmv/bUykcAbmUFMlF3UZogVuTzjOXJUU=";
+}
diff --git a/pkgs/development/libraries/libgit2/1-8-1.nix b/pkgs/development/libraries/libgit2/1-8-1.nix
new file mode 100644
index 000000000000..8d4ffc9112b3
--- /dev/null
+++ b/pkgs/development/libraries/libgit2/1-8-1.nix
@@ -0,0 +1,5 @@
+(import ./build-version.nix) {
+  # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
+  version = "1.8.1";
+  hash = "sha256-J2rCxTecyLbbDdsyBWn9w7r3pbKRMkI9E7RvRgAqBdY=";
+}
diff --git a/pkgs/development/libraries/libgit2/build-version.nix b/pkgs/development/libraries/libgit2/build-version.nix
new file mode 100644
index 000000000000..ed1cad1640cd
--- /dev/null
+++ b/pkgs/development/libraries/libgit2/build-version.nix
@@ -0,0 +1,85 @@
+{ version
+, hash
+}:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, python3
+, zlib
+, libssh2
+, openssl
+, pcre
+, http-parser
+, libiconv
+, Security
+, staticBuild ? stdenv.hostPlatform.isStatic
+# for passthru.tests
+, libgit2-glib
+, python3Packages
+, gitstatus
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgit2";
+  inherit version;
+
+  outputs = ["lib" "dev" "out"];
+
+  src = fetchFromGitHub {
+    owner = "libgit2";
+    repo = "libgit2";
+    rev = "v${version}";
+    inherit hash;
+  };
+
+  cmakeFlags = [
+    "-DUSE_HTTP_PARSER=system"
+    "-DUSE_SSH=ON"
+    "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
+  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
+    "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
+    # For ws2_32, refered to by a `*.pc` file
+    "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
+  ];
+
+  nativeBuildInputs = [ cmake python3 pkg-config ];
+
+  buildInputs = [ zlib libssh2 openssl pcre http-parser ]
+    ++ lib.optional stdenv.isDarwin Security;
+
+  propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
+
+  doCheck = true;
+  checkPhase = ''
+    testArgs=(-v -xonline)
+
+    # slow
+    testArgs+=(-xclone::nonetwork::bad_urls)
+
+    # failed to set permissions on ...: Operation not permitted
+    testArgs+=(-xrepo::init::extended_1)
+    testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
+
+    (
+      set -x
+      ./libgit2_tests ''${testArgs[@]}
+    )
+  '';
+
+  passthru.tests = {
+    inherit libgit2-glib;
+    inherit (python3Packages) pygit2;
+    inherit gitstatus;
+  };
+
+  meta = with lib; {
+    description = "Linkable library implementation of Git that you can use in your application";
+    mainProgram = "git2";
+    homepage = "https://libgit2.org/";
+    license = licenses.gpl2Only;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
deleted file mode 100644
index 58212e00d89e..000000000000
--- a/pkgs/development/libraries/libgit2/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, python3
-, zlib
-, libssh2
-, openssl
-, pcre
-, http-parser
-, libiconv
-, Security
-, staticBuild ? stdenv.hostPlatform.isStatic
-# for passthru.tests
-, libgit2-glib
-, python3Packages
-, gitstatus
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libgit2";
-  version = "1.7.2";
-  # also check the following packages for updates: python3Packages.pygit2 and libgit2-glib
-
-  outputs = ["lib" "dev" "out"];
-
-  src = fetchFromGitHub {
-    owner = "libgit2";
-    repo = "libgit2";
-    rev = "v${version}";
-    hash = "sha256-fVPY/byE2/rxmv/bUykcAbmUFMlF3UZogVuTzjOXJUU=";
-  };
-
-  cmakeFlags = [
-    "-DUSE_HTTP_PARSER=system"
-    "-DUSE_SSH=ON"
-    "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
-  ] ++ lib.optionals stdenv.hostPlatform.isWindows [
-    "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
-    # For ws2_32, refered to by a `*.pc` file
-    "-DCMAKE_LIBRARY_PATH=${stdenv.cc.libc}/lib"
-  ];
-
-  nativeBuildInputs = [ cmake python3 pkg-config ];
-
-  buildInputs = [ zlib libssh2 openssl pcre http-parser ]
-    ++ lib.optional stdenv.isDarwin Security;
-
-  propagatedBuildInputs = lib.optional (!stdenv.isLinux) libiconv;
-
-  doCheck = true;
-  checkPhase = ''
-    testArgs=(-v -xonline)
-
-    # slow
-    testArgs+=(-xclone::nonetwork::bad_urls)
-
-    # failed to set permissions on ...: Operation not permitted
-    testArgs+=(-xrepo::init::extended_1)
-    testArgs+=(-xrepo::template::extended_with_template_and_shared_mode)
-
-    (
-      set -x
-      ./libgit2_tests ''${testArgs[@]}
-    )
-  '';
-
-  passthru.tests = {
-    inherit libgit2-glib;
-    inherit (python3Packages) pygit2;
-    inherit gitstatus;
-  };
-
-  meta = with lib; {
-    description = "Linkable library implementation of Git that you can use in your application";
-    mainProgram = "git2";
-    homepage = "https://libgit2.org/";
-    license = licenses.gpl2Only;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ SuperSandro2000 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 438a7e074836..222ec42c39c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20372,7 +20372,13 @@ with pkgs;
 
   icon-lang = callPackage ../development/interpreters/icon-lang { };
 
-  libgit2 = callPackage ../development/libraries/libgit2 {
+  # Should be flipped for version 1.8.x soon
+  libgit2 = callPackage ../development/libraries/libgit2/1-7-2.nix {
+    inherit (darwin.apple_sdk.frameworks) Security;
+  };
+
+  # Future default version
+  libgit2_1_8 = callPackage ../development/libraries/libgit2/1-8-1.nix {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
