From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] rosenpass: add updateScript
Date: Sat, 05 Jul 2025 07:58:43 +0000
Message-ID: <422642.patch.f11da3b1d22d@nixpkgs.nixlore.dev>
In-Reply-To: <422642@nixpkgs.nixlore.dev>
References: <422642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422642/commits/f11da3b1d22d23b1f51d8debb2a360e54d38e43c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rosenpass/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
index 92502f0c052d..7bd6f4dfd6bc 100644
--- a/pkgs/tools/networking/rosenpass/default.nix
+++ b/pkgs/tools/networking/rosenpass/default.nix
@@ -8,6 +8,7 @@
   cmake,
   libsodium,
   pkg-config,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rosenpass";
@@ -42,7 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installManPage doc/rosenpass.1
   '';
 
-  passthru.tests.rosenpass = nixosTests.rosenpass;
+  passthru = {
+    tests = { inherit (nixosTests) rosenpass; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Build post-quantum-secure VPNs with WireGuard";
