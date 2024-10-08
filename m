From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] julia_111: init at 1.11.0
Date: Tue, 08 Oct 2024 22:33:50 +0000
Message-ID: <347361.patch.e957f43d1143@nixpkgs.nixlore.dev>
In-Reply-To: <347361@nixpkgs.nixlore.dev>
References: <347361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347361/commits/e957f43d114397c9ceb96d6def782b6e0b145198
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix              | 3 ++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 53a5067e783a..16f7bbce0759 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -9,12 +9,14 @@
 , which
 , python3
 , gfortran
+, cacert
 , cmake
 , perl
 , gnum4
 , openssl
 , libxml2
 , zlib
+, buildPackages
 }:
 
 stdenv.mkDerivation rec {
@@ -42,12 +44,18 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libxml2
     zlib
+  ] ++ lib.optionals (lib.versionAtLeast version "1.11") [
+    cacert
   ];
 
   dontUseCmakeConfigure = true;
 
   postPatch = ''
     patchShebangs .
+  '' + lib.optionalString (lib.versionAtLeast version "1.11") ''
+    substituteInPlace deps/curl.mk \
+      --replace-fail 'cd $(dir $<) && $(TAR) jxf $(notdir $<)' \
+                     'cd $(dir $<) && $(TAR) jxf $(notdir $<) && sed -i "s|/usr/bin/env perl|${lib.getExe buildPackages.perl}|" curl-$(CURL_VER)/scripts/cd2nroff'
   '';
 
   makeFlags = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 870bebc0fa98..d344c9e4572e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15183,7 +15183,8 @@ with pkgs;
     julia_110-bin
     julia_111-bin
     julia_19
-    julia_110;
+    julia_110
+    julia_111;
 
   julia-lts = julia_16-bin;
   julia-stable = julia_110;
