From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpwquality: fix building for musl with GCC 14
Date: Sat, 14 Sep 2024 12:27:46 +0000
Message-ID: <341821.patch.1b8563bc93d5@nixpkgs.nixlore.dev>
In-Reply-To: <341821@nixpkgs.nixlore.dev>
References: <341821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341821/commits/1b8563bc93d546b46bd53e658e8cacf1d599b3cc
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libpwquality/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/libpwquality/default.nix b/pkgs/development/libraries/libpwquality/default.nix
index fade2a9194ae..08454fe94de0 100644
--- a/pkgs/development/libraries/libpwquality/default.nix
+++ b/pkgs/development/libraries/libpwquality/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , autoreconfHook
 , perl
 , cracklib
@@ -29,6 +30,12 @@ stdenv.mkDerivation rec {
   patches = [
     # ensure python site-packages goes in $py output
     ./python-binding-prefix.patch
+
+    (fetchpatch {
+      name = "musl.patch";
+      url = "https://github.com/libpwquality/libpwquality/commit/b0fcd96954be89e8c318e5328dd27c40b401de96.patch";
+      hash = "sha256-ykN1hcRKyX3QAqWTH54kUjOxN6+IwRpqQVsujTd9XWs=";
+    })
   ];
 
   nativeBuildInputs = [ autoreconfHook perl ] ++ lib.optionals enablePython [ python ];
