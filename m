From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-option: link to nixos test
Date: Tue, 10 Dec 2024 16:03:37 +0000
Message-ID: <363967.patch.e4206aafdd89@nixpkgs.nixlore.dev>
In-Reply-To: <363967@nixpkgs.nixlore.dev>
References: <363967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363967/commits/e4206aafdd899d14359b6e35d4060cd08bc76747
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
index db6c974288c8..282329ac5285 100644
--- a/pkgs/tools/nix/nixos-option/default.nix
+++ b/pkgs/tools/nix/nixos-option/default.nix
@@ -7,6 +7,7 @@
   pkg-config,
   installShellFiles,
   nix,
+  nixosTests,
 }:
 
 stdenv.mkDerivation {
@@ -31,6 +32,8 @@ stdenv.mkDerivation {
     nix
   ];
 
+  passthru.tests.installer-simpleUefiSystemdBoot = nixosTests.installer.simpleUefiSystemdBoot;
+
   meta = with lib; {
     license = licenses.lgpl2Plus;
     mainProgram = "nixos-option";
