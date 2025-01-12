From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lm_sensors: do not use pname in postInstall
Date: Sun, 12 Jan 2025 17:26:16 +0000
Message-ID: <373242.patch.9b19a5cf61c2@nixpkgs.nixlore.dev>
In-Reply-To: <373242@nixpkgs.nixlore.dev>
References: <373242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373242/commits/9b19a5cf61c2bd0ce82fb8fd6d74c6b8a3e06328
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 26b2a1a4c64e..bf35fa9801f4 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -17,7 +17,7 @@ let
   tag = lib.replaceStrings [ "." ] [ "-" ] version;
 in
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "lm-sensors";
   inherit version;
 
@@ -84,8 +84,8 @@ stdenv.mkDerivation rec {
   # complicated, it is easier to remove them post-install.
   postInstall =
     ''
-      mkdir -p $doc/share/doc/${pname}
-      cp -r configs doc/* $doc/share/doc/${pname}
+      mkdir -p $doc/share/doc/lm_sensors
+      cp -r configs doc/* $doc/share/doc/lm_sensors
     ''
     + lib.optionalString stdenv.hostPlatform.isStatic ''
       rm $out/lib/*.so*
