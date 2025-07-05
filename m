From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rosenpass: avoid with lib;
Date: Sat, 05 Jul 2025 07:58:41 +0000
Message-ID: <422642.patch.f941ae9c61d9@nixpkgs.nixlore.dev>
In-Reply-To: <422642@nixpkgs.nixlore.dev>
References: <422642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422642/commits/f941ae9c61d9f0968eb34870c4bf49a61547a716
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/rosenpass/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
index 80095944c552..11e81fba09ef 100644
--- a/pkgs/tools/networking/rosenpass/default.nix
+++ b/pkgs/tools/networking/rosenpass/default.nix
@@ -44,14 +44,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.tests.rosenpass = nixosTests.rosenpass;
 
-  meta = with lib; {
+  meta = {
     description = "Build post-quantum-secure VPNs with WireGuard";
     homepage = "https://rosenpass.eu/";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit # or
       asl20
     ];
-    maintainers = with maintainers; [ wucke13 ];
+    maintainers = with lib.maintainers; [ wucke13 ];
     platforms = [
       "aarch64-darwin"
       "aarch64-linux"
