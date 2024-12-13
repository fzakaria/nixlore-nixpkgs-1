From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nrsc5: fix build with GCC 14
Date: Fri, 13 Dec 2024 07:10:00 +0000
Message-ID: <364821.patch.7e27d50a28b5@nixpkgs.nixlore.dev>
In-Reply-To: <364821@nixpkgs.nixlore.dev>
References: <364821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364821/commits/7e27d50a28b5a1c62ab94e97e4845db41eb16334
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrsc5/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nr/nrsc5/package.nix b/pkgs/by-name/nr/nrsc5/package.nix
index ddb35c80c66e..d15f1ca7c413 100644
--- a/pkgs/by-name/nr/nrsc5/package.nix
+++ b/pkgs/by-name/nr/nrsc5/package.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation {
     sed -i '/GIT_REPOSITORY/d' CMakeLists.txt
     sed -i '/GIT_TAG/d' CMakeLists.txt
     sed -i "s:set (FAAD2_PREFIX .*):set (FAAD2_PREFIX \"$srcRoot/faad2-prefix\"):" CMakeLists.txt
+    # see https://github.com/dsvensson/faad2/pull/2
+    substituteInPlace $faadSrc/libfaad/pns.c \
+      --replace-fail 'r1_dep = __r1;' 'r1_dep = *__r1;' \
+      --replace-fail 'r2_dep = __r2;' 'r2_dep = *__r2;'
   '';
 
   nativeBuildInputs = [
