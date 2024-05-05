From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giac: fix build on darwin
Date: Sun, 05 May 2024 19:24:33 +0000
Message-ID: <309356.patch.bc9d41e6c18f@nixpkgs.nixlore.dev>
In-Reply-To: <309356@nixpkgs.nixlore.dev>
References: <309356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309356/commits/bc9d41e6c18fbc235f4c00b4d699e9b9bfa26404
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/giac/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
index 0dc12b6dcb05..db074763d911 100644
--- a/pkgs/applications/science/math/giac/default.nix
+++ b/pkgs/applications/science/math/giac/default.nix
@@ -94,6 +94,8 @@ stdenv.mkDerivation rec {
     "--enable-gc" "--enable-png" "--enable-gsl" "--enable-lapack"
     "--enable-pari" "--enable-ntl" "--enable-gmpxx" # "--enable-cocoa"
     "--enable-ao" "--enable-ecm" "--enable-glpk"
+    # fails to build with more recent standards, eg on darwin
+    "CXXFLAGS=-std=c++11" "CFLAGS=-Wno-error=implicit-function-declaration"
   ] ++ lib.optionals enableGUI [
     "--enable-gui" "--with-x"
   ] ++ lib.optionals (!enableGUI) [
