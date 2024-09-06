From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] primme: fix makeFlags
Date: Fri, 06 Sep 2024 11:37:51 +0000
Message-ID: <340062.patch.02a00439b005@nixpkgs.nixlore.dev>
In-Reply-To: <340062@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062/commits/02a00439b005ce3b04d52738872911fe1f51c501
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primme/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/primme/package.nix b/pkgs/by-name/pr/primme/package.nix
index da7d0833eefb..ee2d1bc75d69 100644
--- a/pkgs/by-name/pr/primme/package.nix
+++ b/pkgs/by-name/pr/primme/package.nix
@@ -21,7 +21,13 @@ stdenv.mkDerivation {
 
   strictDeps = true;
 
-  makeFlags = lib.optionals blas.isILP64 [ "CFLAGS='$CFLAGS -DPRIMME_BLASINT_SIZE=64'" ];
+  preConfigure =
+    ''
+      export PREFIX=$out
+    ''
+    + lib.optionalString blas.isILP64 ''
+      export CFLAGS="$CFLAGS -DPRIMME_BLASINT_SIZE=64"
+    '';
 
   nativeBuildInputs = [
     gnumake
