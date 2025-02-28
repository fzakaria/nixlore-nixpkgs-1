From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sedutil: 1.20.0 -> 1.49.6
Date: Fri, 28 Feb 2025 14:08:26 +0000
Message-ID: <385805.patch.d420dcce0466@nixpkgs.nixlore.dev>
In-Reply-To: <385805@nixpkgs.nixlore.dev>
References: <385805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385805/commits/d420dcce0466b4a5262f85253369a0d6a252708d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sedutil/package.nix | 32 ++++++++++++-----------------
 1 file changed, 13 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/se/sedutil/package.nix b/pkgs/by-name/se/sedutil/package.nix
index 946b40c512b8..794b4c1af612 100644
--- a/pkgs/by-name/se/sedutil/package.nix
+++ b/pkgs/by-name/se/sedutil/package.nix
@@ -2,46 +2,40 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   autoreconfHook,
+  systemdLibs,
+  libnvme,
 }:
 
 stdenv.mkDerivation rec {
   pname = "sedutil";
-  version = "1.20.0";
+  version = "1.49.6";
 
   src = fetchFromGitHub {
     owner = "Drive-Trust-Alliance";
     repo = "sedutil";
-    rev = version;
-    sha256 = "sha256-NG/7aqe48ShHWW5hW8axYWV4+zX0dBE7Wy9q58l0S3E=";
+    tag = version;
+    hash = "sha256-5Fj5bFjtkaxan2vqQTxxlpcR3FK2HrFS6/9cM2xaZRI=";
   };
 
-  patches = [
-    # Fix for gcc-13 pending upstream inclusion:
-    #   https://github.com/Drive-Trust-Alliance/sedutil/pull/425
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/Drive-Trust-Alliance/sedutil/commit/927cd88cad7bea94c2eebecc18f7881f0defaccb.patch";
-      hash = "sha256-/Lvn3CQd7pzNhLa7sQY8VwbyJK/jEM5FzLijTQnzXx8=";
-    })
-  ];
-
   postPatch = ''
     patchShebangs .
   '';
 
-  nativeBuildInputs = [
-    autoreconfHook
+  nativeBuildInputs = [ autoreconfHook ];
+
+  buildInputs = [
+    systemdLibs
+    libnvme
   ];
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description = "DTA sedutil Self encrypting drive software";
     homepage = "https://www.drivetrust.com";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "sedutil-cli";
   };
 }
