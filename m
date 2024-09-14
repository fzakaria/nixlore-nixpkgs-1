From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mtxclient: move to by-name and reformat
Date: Sat, 14 Sep 2024 13:27:45 +0000
Message-ID: <341831.patch.1b016ab476fe@nixpkgs.nixlore.dev>
In-Reply-To: <341831@nixpkgs.nixlore.dev>
References: <341831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341831/commits/1b016ab476fe6e07bdfe35c58153b1c28cb0845a
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtxclient/package.nix         | 70 +++++++++++++++++++
 .../libraries/mtxclient/default.nix           | 65 -----------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 70 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/mt/mtxclient/package.nix
 delete mode 100644 pkgs/development/libraries/mtxclient/default.nix

diff --git a/pkgs/by-name/mt/mtxclient/package.nix b/pkgs/by-name/mt/mtxclient/package.nix
new file mode 100644
index 000000000000..2d47a07b2645
--- /dev/null
+++ b/pkgs/by-name/mt/mtxclient/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  coeurl,
+  curl,
+  libevent,
+  nlohmann_json,
+  olm,
+  openssl,
+  re2,
+  spdlog,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mtxclient";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "Nheko-Reborn";
+    repo = "mtxclient";
+    rev = "v${version}";
+    hash = "sha256-luWcbYCv5OM3aidxiO7glqD+VYnCZMElZYaPKbtvMYI=";
+  };
+
+  postPatch = ''
+    # See https://github.com/gabime/spdlog/issues/1897
+    sed -i '1a add_compile_definitions(SPDLOG_FMT_EXTERNAL)' CMakeLists.txt
+  '';
+
+  cmakeFlags = [
+    # Network requiring tests can't be disabled individually:
+    # https://github.com/Nheko-Reborn/mtxclient/issues/22
+    "-DBUILD_LIB_TESTS=OFF"
+    "-DBUILD_LIB_EXAMPLES=OFF"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    coeurl
+    curl
+    libevent
+    nlohmann_json
+    olm
+    openssl
+    re2
+    spdlog
+  ];
+
+  meta = with lib; {
+    description = "Client API library for the Matrix protocol";
+    homepage = "https://github.com/Nheko-Reborn/mtxclient";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      fpletz
+      pstn
+      rnhmjoj
+    ];
+    platforms = platforms.all;
+    # Should be fixable if a higher clang version is used, see:
+    # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
deleted file mode 100644
index 35d0f55675fe..000000000000
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, coeurl
-, curl
-, libevent
-, nlohmann_json
-, olm
-, openssl
-, re2
-, spdlog
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mtxclient";
-  version = "0.10.0";
-
-  src = fetchFromGitHub {
-    owner = "Nheko-Reborn";
-    repo = "mtxclient";
-    rev = "v${version}";
-    hash = "sha256-luWcbYCv5OM3aidxiO7glqD+VYnCZMElZYaPKbtvMYI=";
-  };
-
-  postPatch = ''
-    # See https://github.com/gabime/spdlog/issues/1897
-    sed -i '1a add_compile_definitions(SPDLOG_FMT_EXTERNAL)' CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    # Network requiring tests can't be disabled individually:
-    # https://github.com/Nheko-Reborn/mtxclient/issues/22
-    "-DBUILD_LIB_TESTS=OFF"
-    "-DBUILD_LIB_EXAMPLES=OFF"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    coeurl
-    curl
-    libevent
-    nlohmann_json
-    olm
-    openssl
-    re2
-    spdlog
-  ];
-
-  meta = with lib; {
-    description = "Client API library for the Matrix protocol";
-    homepage = "https://github.com/Nheko-Reborn/mtxclient";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fpletz pstn rnhmjoj ];
-    platforms = platforms.all;
-    # Should be fixable if a higher clang version is used, see:
-    # https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619287177
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1bec0857df1a..c6ccf48da478 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22160,8 +22160,6 @@ with pkgs;
 
   mtpfs = callPackage ../tools/filesystems/mtpfs { };
 
-  mtxclient = callPackage ../development/libraries/mtxclient { };
-
   mu = callPackage ../tools/networking/mu { };
 
   mueval = callPackage ../development/tools/haskell/mueval { };
