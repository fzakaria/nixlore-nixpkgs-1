From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] nzbget: move to by-name
Date: Thu, 22 Aug 2024 10:51:23 +0000
Message-ID: <336519.patch.46e97d9c7160@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/46e97d9c7160bcb621702e62bf29d971f7f89a1b
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix       | 62 ++++++++++++++++++++++++
 pkgs/tools/networking/nzbget/default.nix | 62 ------------------------
 pkgs/top-level/all-packages.nix          |  2 -
 3 files changed, 62 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/nz/nzbget/package.nix
 delete mode 100644 pkgs/tools/networking/nzbget/default.nix

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
new file mode 100644
index 000000000000..19323e18fc5d
--- /dev/null
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, autoreconfHook
+, boost
+, pkg-config
+, gnutls
+, libgcrypt
+, libpar2
+, libcap
+, libsigcxx
+, libxml2
+, ncurses
+, openssl
+, zlib
+, nixosTests
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nzbget";
+  version = "24.1";
+
+  src = fetchFromGitHub {
+    owner = "nzbgetcom";
+    repo = "nzbget";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-HovfnTsgu07/lp/spI+iA8H7lOj0Qyrri2MOJKyMKHQ=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+
+  buildInputs = [
+    boost
+    gnutls
+    libgcrypt
+    libpar2
+    libcap
+    libsigcxx
+    libxml2
+    ncurses
+    openssl
+    zlib
+  ];
+
+  prePatch = ''
+    sed -i 's/AC_INIT.*/AC_INIT( nzbget, m4_esyscmd_s( echo ${finalAttrs.version} ) )/' configure.ac
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.tests = { inherit (nixosTests) nzbget; };
+
+  meta = with lib; {
+    homepage = "https://nzbget.com/";
+    changelog = "https://github.com/nzbgetcom/nzbget/releases/tag/v${finalAttrs.version}";
+    license = licenses.gpl2Plus;
+    description = "Command line tool for downloading files from news servers";
+    maintainers = with maintainers; [ pSub devusb ];
+    platforms = with platforms; unix;
+    mainProgram = "nzbget";
+  };
+})
diff --git a/pkgs/tools/networking/nzbget/default.nix b/pkgs/tools/networking/nzbget/default.nix
deleted file mode 100644
index 19323e18fc5d..000000000000
--- a/pkgs/tools/networking/nzbget/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, boost
-, pkg-config
-, gnutls
-, libgcrypt
-, libpar2
-, libcap
-, libsigcxx
-, libxml2
-, ncurses
-, openssl
-, zlib
-, nixosTests
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nzbget";
-  version = "24.1";
-
-  src = fetchFromGitHub {
-    owner = "nzbgetcom";
-    repo = "nzbget";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-HovfnTsgu07/lp/spI+iA8H7lOj0Qyrri2MOJKyMKHQ=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
-
-  buildInputs = [
-    boost
-    gnutls
-    libgcrypt
-    libpar2
-    libcap
-    libsigcxx
-    libxml2
-    ncurses
-    openssl
-    zlib
-  ];
-
-  prePatch = ''
-    sed -i 's/AC_INIT.*/AC_INIT( nzbget, m4_esyscmd_s( echo ${finalAttrs.version} ) )/' configure.ac
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.tests = { inherit (nixosTests) nzbget; };
-
-  meta = with lib; {
-    homepage = "https://nzbget.com/";
-    changelog = "https://github.com/nzbgetcom/nzbget/releases/tag/v${finalAttrs.version}";
-    license = licenses.gpl2Plus;
-    description = "Command line tool for downloading files from news servers";
-    maintainers = with maintainers; [ pSub devusb ];
-    platforms = with platforms; unix;
-    mainProgram = "nzbget";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3450ec74ab5..1f7944496abd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10875,8 +10875,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security CoreServices;
   };
 
-  nzbget = callPackage ../tools/networking/nzbget { };
-
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
   oath-toolkit = callPackage ../tools/security/oath-toolkit { };
