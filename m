From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clac: 0.3.3-unstable-2021-09-06 -> 0.3.4
Date: Fri, 17 Jan 2025 15:53:44 +0000
Message-ID: <374581.patch.7707274b17bb@nixpkgs.nixlore.dev>
In-Reply-To: <374581@nixpkgs.nixlore.dev>
References: <374581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374581/commits/7707274b17bb3b6df32ab894b03158f1dca7e557
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clac/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/cl/clac/package.nix b/pkgs/by-name/cl/clac/package.nix
index 515817e4189d..3f0402b4edb6 100644
--- a/pkgs/by-name/cl/clac/package.nix
+++ b/pkgs/by-name/cl/clac/package.nix
@@ -2,17 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "clac";
-  version = "0.3.3-unstable-2021-09-06";
+  version = "0.3.4";
 
   src = fetchFromGitHub {
     owner = "soveran";
     repo = "clac";
-    rev = "beae8c4bc89912f4cd66bb875585fa471692cd54";
-    sha256 = "XaULDkFF9OZW7Hbh60wbGgvCJ6L+3gZNGQ9uQv3G0zU=";
+    tag = finalAttrs.version;
+    hash = "sha256-DcW35jKIZQqkNa5Y6am2e5/TAEg3Fo2n+fHG3nOpNzM=";
   };
 
   makeFlags = [ "PREFIX=$(out)" ];
@@ -22,12 +23,18 @@ stdenv.mkDerivation rec {
     cp README* LICENSE "$out/share/doc/clac"
   '';
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Interactive stack-based calculator";
     homepage = "https://github.com/soveran/clac";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.unix;
+    changelog = "https://github.com/soveran/clac/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [
+      gepbird
+      raskin
+    ];
+    platforms = lib.platforms.unix;
     mainProgram = "clac";
   };
-}
+})
