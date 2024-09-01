From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] liberasurecode: 1.6.3 -> 1.6.4
Date: Sun, 01 Sep 2024 19:45:46 +0000
Message-ID: <338883.patch.5eeb24425935@nixpkgs.nixlore.dev>
In-Reply-To: <338883@nixpkgs.nixlore.dev>
References: <338883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338883/commits/5eeb24425935bb2422910ca2627960004a3ee48b
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/liberasurecode/compare/1.6.3...1.6.4
---
 pkgs/by-name/li/liberasurecode/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/liberasurecode/package.nix b/pkgs/by-name/li/liberasurecode/package.nix
index e501324ecee5..e2ae9d380f83 100644
--- a/pkgs/by-name/li/liberasurecode/package.nix
+++ b/pkgs/by-name/li/liberasurecode/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation rec {
   pname = "liberasurecode";
-  version = "1.6.3";
+  version = "1.6.4";
 
   outputs = [
     "out"
@@ -20,17 +20,17 @@ stdenv.mkDerivation rec {
 
   src = fetchFromGitHub {
     owner = "openstack";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-HCp+FQ9nq4twk6FtfKhzT80wXXJbvG+clrDO2/9ATpU=";
+    repo = "liberasurecode";
+    rev = "refs/tags/${version}";
+    hash = "sha256-KYXlRjUudWhFbhyv9V1fmqwBw3/vTBfusxafaNG+Q40=";
   };
 
   postPatch = ''
     substituteInPlace doc/doxygen.cfg.in \
-      --replace "GENERATE_MAN           = NO" "GENERATE_MAN           = YES"
+      --replace-fail "GENERATE_MAN           = NO" "GENERATE_MAN           = YES"
 
     substituteInPlace Makefile.am src/Makefile.am \
-      --replace "-Werror" ""
+      --replace-fail "-Werror" ""
   '';
 
   nativeBuildInputs = [
