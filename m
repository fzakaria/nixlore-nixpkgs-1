From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nzbget: move to by-name
Date: Sun, 11 Aug 2024 15:27:33 +0000
Message-ID: <333931.patch.e0d4ac275b1f@nixpkgs.nixlore.dev>
In-Reply-To: <333931@nixpkgs.nixlore.dev>
References: <333931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333931/commits/e0d4ac275b1f1a8b7ebc765c0ff845a574824cb0
X-GitHub-Login: devusb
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
index 0420320704d3..8391bf9fc2f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10931,8 +10931,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security CoreServices;
   };
 
-  nzbget = callPackage ../tools/networking/nzbget { };
-
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
   oath-toolkit = callPackage ../tools/security/oath-toolkit { };
