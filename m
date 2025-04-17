From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kexec-tools: passthru kexec tests
Date: Thu, 17 Apr 2025 18:23:40 +0000
Message-ID: <399539.patch.403b07900fbd@nixpkgs.nixlore.dev>
In-Reply-To: <399539@nixpkgs.nixlore.dev>
References: <399539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399539/commits/403b07900fbd3faf48e75190462bafc583434c11
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ke/kexec-tools/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 5eef5475390e..f546ac0e3747 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -4,6 +4,7 @@
   buildPackages,
   fetchurl,
   fetchpatch,
+  nixosTests,
   zlib,
 }:
 
@@ -46,6 +47,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  passthru.tests.kexec = nixosTests.kexec;
+
   meta = with lib; {
     homepage = "http://horms.net/projects/kexec/kexec-tools";
     description = "Tools related to the kexec Linux feature";
