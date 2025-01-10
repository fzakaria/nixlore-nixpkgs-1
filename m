From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ciftilib: unbreak
Date: Fri, 10 Jan 2025 23:49:43 +0000
Message-ID: <372788.patch.8d144f894573@nixpkgs.nixlore.dev>
In-Reply-To: <372788@nixpkgs.nixlore.dev>
References: <372788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372788/commits/8d144f8945735f76e39fe9994be1145285bb14c5
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/ciftilib/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ci/ciftilib/package.nix b/pkgs/by-name/ci/ciftilib/package.nix
index e50f84820b52..83a58b6bc351 100644
--- a/pkgs/by-name/ci/ciftilib/package.nix
+++ b/pkgs/by-name/ci/ciftilib/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "Washington-University";
     repo = "CiftiLib";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-xc2dpMse4SozYEV/w3rXCrh1LKpTThq5nHB2y5uAD0A=";
   };
 
@@ -32,8 +32,9 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DCMAKE_CTEST_ARGUMENTS=--exclude-regex;'big|datatype-md5'" ];
 
-  # error: no member named 'file_string' in 'boost::filesystem::path'
-  env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3";
+  # error: no member named 'file_string' in 'boost::filesystem::path';
+  # error: 'class boost::filesystem::path' has no member named 'normalize', resp.
+  env.NIX_CFLAGS_COMPILE = "-UCIFTILIB_BOOST_NO_FSV3 -UCIFTILIB_BOOST_NO_CANONICAL";
 
   doCheck = true;
 
