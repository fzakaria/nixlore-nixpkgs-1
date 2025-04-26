From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openbao: Don't use explicit Go version
Date: Sat, 26 Apr 2025 15:24:50 +0000
Message-ID: <402063.patch.f503fd25a09a@nixpkgs.nixlore.dev>
In-Reply-To: <402063@nixpkgs.nixlore.dev>
References: <402063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402063/commits/f503fd25a09a87925ae34f04c7a4e66098fc245f
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
index a66e487207dd..6d0f3262cf10 100644
--- a/pkgs/by-name/op/openbao/package.nix
+++ b/pkgs/by-name/op/openbao/package.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  go_1_24,
   installShellFiles,
   versionCheckHook,
   nix-update-script,
@@ -13,7 +12,7 @@
   withHsm ? stdenvNoCC.hostPlatform.isLinux,
 }:
 
-buildGoModule.override { go = go_1_24; } (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "openbao";
   version = "2.2.1";
 
