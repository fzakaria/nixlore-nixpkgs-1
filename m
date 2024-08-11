From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nzbget: 24.1 -> 24.2
Date: Sun, 11 Aug 2024 15:27:34 +0000
Message-ID: <333931.patch.392f3c9396c7@nixpkgs.nixlore.dev>
In-Reply-To: <333931@nixpkgs.nixlore.dev>
References: <333931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333931/commits/392f3c9396c7b6329f8190253a3581a58fc85c8e
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbget/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nz/nzbget/package.nix b/pkgs/by-name/nz/nzbget/package.nix
index 19323e18fc5d..165ee6dfc827 100644
--- a/pkgs/by-name/nz/nzbget/package.nix
+++ b/pkgs/by-name/nz/nzbget/package.nix
@@ -1,7 +1,8 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, autoreconfHook
+, fetchpatch2
+, cmake
 , boost
 , pkg-config
 , gnutls
@@ -13,21 +14,30 @@
 , ncurses
 , openssl
 , zlib
+, deterministic-uname
 , nixosTests
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nzbget";
-  version = "24.1";
+  version = "24.2";
 
   src = fetchFromGitHub {
     owner = "nzbgetcom";
     repo = "nzbget";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-HovfnTsgu07/lp/spI+iA8H7lOj0Qyrri2MOJKyMKHQ=";
+    hash = "sha256-+iJ5n/meBrMxKHSLxL5QJ7+TI0RMfAM5n/8dwYupGoU=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  patches = [
+    (fetchpatch2 {
+      # status page buffer overflow fix: https://github.com/nzbgetcom/nzbget/pull/346 -- remove when version > 24.2
+      url = "https://github.com/nzbgetcom/nzbget/commit/f89978f7479cbb0ff2f96c8632d9d2f31834e6c8.patch";
+      hash = "sha256-9K7PGzmoZ8cvEKBm5htfw5fr1GBSddNkDC/Vi4ngRto=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake pkg-config ];
 
   buildInputs = [
     boost
@@ -42,8 +52,13 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  prePatch = ''
-    sed -i 's/AC_INIT.*/AC_INIT( nzbget, m4_esyscmd_s( echo ${finalAttrs.version} ) )/' configure.ac
+  postPatch = ''
+    substituteInPlace daemon/util/Util.cpp \
+      --replace-fail "std::string(\"uname \")" "std::string(\"${lib.getExe deterministic-uname} \")"
+  '';
+
+  postInstall = ''
+    install -Dm444 nzbget.conf $out/share/nzbget/nzbget.conf
   '';
 
   enableParallelBuilding = true;
