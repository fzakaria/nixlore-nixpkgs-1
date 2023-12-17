From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] TEST - does this fix linux
Date: Sun, 17 Dec 2023 04:23:05 +0000
Message-ID: <274885.patch.de40eed7062c@nixpkgs.nixlore.dev>
In-Reply-To: <274885@nixpkgs.nixlore.dev>
References: <274885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274885/commits/de40eed7062c25bbb128195b9dba29e8deea891e
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caqe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/caqe/package.nix b/pkgs/by-name/ca/caqe/package.nix
index c73643d5b648..7cd6fddc1d0b 100644
--- a/pkgs/by-name/ca/caqe/package.nix
+++ b/pkgs/by-name/ca/caqe/package.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , nix-update-script
 , cmake
+, pkg-config
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,6 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     cmake
+    pkg-config
   ];
 
   env = lib.optionalAttrs stdenv.cc.isClang {
