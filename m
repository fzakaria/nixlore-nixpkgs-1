From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cargo-risczero: add passthru.updateScript
Date: Wed, 06 Nov 2024 04:46:25 +0000
Message-ID: <353953.patch.37261f87d59c@nixpkgs.nixlore.dev>
In-Reply-To: <353953@nixpkgs.nixlore.dev>
References: <353953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353953/commits/37261f87d59c63db0aef819773bf0e229d79e0b9
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-risczero/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
index b453cff8fc5e..522db664d61c 100644
--- a/pkgs/by-name/ca/cargo-risczero/package.nix
+++ b/pkgs/by-name/ca/cargo-risczero/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   darwin,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -34,11 +35,13 @@ rustPlatform.buildRustPackage rec {
   # The tests require network access which is not available in sandboxed Nix builds.
   doCheck = false;
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
     description = "Cargo extension to help create, manage, and test RISC Zero projects";
     mainProgram = "cargo-risczero";
     homepage = "https://risczero.com";
-    license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ cameronfyfe ];
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ cameronfyfe ];
   };
 }
