From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openal-soft: 1.24.2 -> 1.24.3, modernize
Date: Mon, 02 Jun 2025 12:29:08 +0000
Message-ID: <413216.patch.edb66477bd66@nixpkgs.nixlore.dev>
In-Reply-To: <413216@nixpkgs.nixlore.dev>
References: <413216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413216/commits/edb66477bd66dd4717900d600b4cad9295eec68b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openalSoft/package.nix | 42 +++++++++++++++-----------
 1 file changed, 24 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/openalSoft/package.nix b/pkgs/by-name/op/openalSoft/package.nix
index c51300ebfb79..44fab06084ac 100644
--- a/pkgs/by-name/op/openalSoft/package.nix
+++ b/pkgs/by-name/op/openalSoft/package.nix
@@ -14,17 +14,18 @@
   pulseSupport ? !stdenv.hostPlatform.isDarwin,
   libpulseaudio,
   nix-update-script,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "openal-soft";
-  version = "1.24.2";
+  version = "1.24.3";
 
   src = fetchFromGitHub {
     owner = "kcat";
     repo = "openal-soft";
-    rev = version;
-    sha256 = "sha256-ECrIkxMACPsWehtJWwTmoYj6hGcsdxwVuTiQywG36Y8=";
+    tag = finalAttrs.version;
+    hash = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";
   };
 
   strictDeps = true;
@@ -45,28 +46,33 @@ stdenv.mkDerivation rec {
     [
       # Automatically links dependencies without having to rely on dlopen, thus
       # removes the need for NIX_LDFLAGS.
-      "-DALSOFT_DLOPEN=OFF"
-
+      (lib.cmakeBool "ALSOFT_DLOPEN" false)
       # allow oal-soft to find its own data files (e.g. HRTF profiles)
-      "-DALSOFT_SEARCH_INSTALL_DATADIR=1"
+      (lib.cmakeBool "ALSOFT_SEARCH_INSTALL_DATADIR" true)
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       # https://github.com/NixOS/nixpkgs/issues/183774
-      "-DALSOFT_BACKEND_OSS=OFF"
+      (lib.cmakeBool "ALSOFT_BACKEND_OSS" false)
     ];
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "^(\\d+\\.\\d+\\.\\d+)$"
-    ];
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
   };
 
-  meta = with lib; {
+  meta = {
     description = "OpenAL alternative";
     homepage = "https://openal-soft.org/";
-    license = licenses.lgpl2;
-    maintainers = with maintainers; [ ftrvxmtrx ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/kcat/openal-soft/blob/master/ChangeLog";
+    license = lib.licenses.lgpl2;
+    pkgConfigModules = [ "openal" ];
+    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    platforms = lib.platforms.unix;
   };
-}
+})
