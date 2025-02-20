From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rpm: fix darwin build
Date: Thu, 20 Feb 2025 02:27:10 +0000
Message-ID: <383538.patch.403908058a67@nixpkgs.nixlore.dev>
In-Reply-To: <383538@nixpkgs.nixlore.dev>
References: <383538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383538/commits/403908058a679038321fc9d3c9eac262f589aade
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/rpm/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/rpm/default.nix b/pkgs/tools/package-management/rpm/default.nix
index 188155a34617..dbf483500adf 100644
--- a/pkgs/tools/package-management/rpm/default.nix
+++ b/pkgs/tools/package-management/rpm/default.nix
@@ -44,10 +44,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-UmR+EmODZFM6tnHLyOSFyW+fCIidk/4O0QSmYyZhEk8=";
   };
 
-  postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python3.sitePackages}#' python/CMakeLists.txt
-    sed -i 's#PATHS ENV MYPATH#PATHS ENV PATH#' CMakeLists.txt
-  '';
+  postPatch =
+    ''
+      sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python3.sitePackages}#' python/CMakeLists.txt
+      sed -i 's#PATHS ENV MYPATH#PATHS ENV PATH#' CMakeLists.txt
+    ''
+    # clang: error: unknown argument: '-fhardened'
+    + lib.optionalString stdenv.cc.isClang ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "-fhardened" ""
+    '';
 
   outputs =
     [
