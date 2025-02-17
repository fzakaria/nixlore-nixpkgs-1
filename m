From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] curv: fix build on aarch64
Date: Mon, 17 Feb 2025 11:26:49 +0000
Message-ID: <382801.patch.6a9d76045c18@nixpkgs.nixlore.dev>
In-Reply-To: <382801@nixpkgs.nixlore.dev>
References: <382801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382801/commits/6a9d76045c184788cfc72f5e3a8322fe92060d46
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curv/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cu/curv/package.nix b/pkgs/by-name/cu/curv/package.nix
index a70b9ac3d5d6..ae6d0b8f3ac7 100644
--- a/pkgs/by-name/cu/curv/package.nix
+++ b/pkgs/by-name/cu/curv/package.nix
@@ -58,16 +58,21 @@ stdenv.mkDerivation rec {
       llvmPackages.openmp
     ];
 
+  # force char to be unsigned on aarch64
+  # https://codeberg.org/doug-moen/curv/issues/227
+  NIX_CFLAGS_COMPILE = [ "-fsigned-char" ];
+
   # GPU tests do not work in sandbox, instead we do this for sanity
-  checkPhase = ''
-    runHook preCheck
-    test "$($out/bin/curv -x 2 + 2)" -eq "4"
-    runHook postCheck
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    test "$(set -x; $out/bin/curv -x "2 + 2")" -eq "4"
+    runHook postInstallCheck
   '';
 
   meta = with lib; {
     description = "2D and 3D geometric modelling programming language for creating art with maths";
-    homepage = "https://github.com/curv3d/curv";
+    homepage = "https://codeberg.org/doug-moen/curv";
     license = licenses.asl20;
     platforms = platforms.all;
     broken = stdenv.hostPlatform.isDarwin;
