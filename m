From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpsl: don't make first output conditional if build statically
Date: Fri, 23 Aug 2024 22:54:11 +0000
Message-ID: <336884.patch.6e725d468c2b@nixpkgs.nixlore.dev>
In-Reply-To: <336884@nixpkgs.nixlore.dev>
References: <336884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336884/commits/6e725d468c2bf2efcd732e2c1880bc32c4c3ee8c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can cause surprises if no output is chosen.
---
 pkgs/development/libraries/libpsl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libpsl/default.nix b/pkgs/development/libraries/libpsl/default.nix
index f1b2fbbab4fb..1659a55cb4ef 100644
--- a/pkgs/development/libraries/libpsl/default.nix
+++ b/pkgs/development/libraries/libpsl/default.nix
@@ -23,8 +23,9 @@ stdenv.mkDerivation rec {
     hash = "sha256-mp9qjG7bplDPnqVUdc0XLdKEhzFoBOnHMgLZdXLNOi0=";
   };
 
-  # bin/psl-make-dafsa brings a large runtime closure through python3
-  outputs = lib.optional (!stdenv.hostPlatform.isStatic) "bin" ++ [ "out" "dev" ];
+  outputs = [ "out" "dev" ]
+    # bin/psl-make-dafsa brings a large runtime closure through python3
+    ++ lib.optional (!stdenv.hostPlatform.isStatic) "bin";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
       the domain in a user interface or sorting domain lists by site.
     '';
     homepage = "https://rockdaboot.github.io/libpsl/";
-    changelog = "https://raw.githubusercontent.com/rockdaboot/${pname}/${pname}-${version}/NEWS";
+    changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${version}/NEWS";
     license = licenses.mit;
     maintainers = [ maintainers.c0bw3b ];
     mainProgram = "psl";
