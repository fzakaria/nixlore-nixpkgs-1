From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eztrace: 1.1-11 -> 2.1.1
Date: Fri, 04 Apr 2025 05:56:15 +0000
Message-ID: <395939.patch.d8cc70ecc6c8@nixpkgs.nixlore.dev>
In-Reply-To: <395939@nixpkgs.nixlore.dev>
References: <395939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395939/commits/d8cc70ecc6c86490685fca9799213fefc8b6edfc
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eztrace/package.nix | 48 ++++++++++++++---------------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
index 8a5b3dbeb91c..4fa5ce5b0573 100644
--- a/pkgs/by-name/ez/eztrace/package.nix
+++ b/pkgs/by-name/ez/eztrace/package.nix
@@ -2,43 +2,41 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  gfortran,
-  libelf,
-  libiberty,
-  zlib,
-  # Once https://gitlab.com/eztrace/eztrace/-/issues/41
-  # is released we can switch to latest binutils.
-  libbfd_2_38,
-  libopcodes_2_38,
-  autoreconfHook,
+  cmake,
+  otf2,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "EZTrace";
-  version = "1.1-11";
+  version = "2.1.1";
 
   src = fetchFromGitLab {
     owner = "eztrace";
     repo = "eztrace";
-    rev = "eztrace-${version}";
-    hash = "sha256-A6HMr4ib5Ka1lTbbTQOdq3kIdCoN/CwAKRdXdv9wpfU=";
+    tag = finalAttrs.version;
+    hash = "sha256-ccW4YjEf++tkdIJLze2x8B/SWbBBXnYt8UV9OH8+KGU=";
   };
 
   nativeBuildInputs = [
-    gfortran
-    autoreconfHook
-  ];
-  buildInputs = [
-    libelf
-    libiberty
-    zlib
-    libbfd_2_38
-    libopcodes_2_38
+    cmake
+    otf2
   ];
 
-  meta = with lib; {
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Tool that aims at generating automatically execution trace from HPC programs";
-    license = licenses.cecill-b;
+    homepage = "https://eztrace.gitlab.io/eztrace/";
+    changelog = "https://gitlab.com/eztrace/eztrace/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.cecill-b;
+    broken = stdenv.hostPlatform.isDarwin;
     maintainers = [ ];
   };
-}
+})
