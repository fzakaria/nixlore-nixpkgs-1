From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mycelium: add update script
Date: Tue, 20 Aug 2024 17:01:10 +0000
Message-ID: <336112.patch.ac5507c9cb00@nixpkgs.nixlore.dev>
In-Reply-To: <336112@nixpkgs.nixlore.dev>
References: <336112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336112/commits/ac5507c9cb0061bb0ede20dd7794eb2a75b82c5e
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/my/mycelium/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/my/mycelium/package.nix b/pkgs/by-name/my/mycelium/package.nix
index 04a1714826bf..2a89fda57607 100644
--- a/pkgs/by-name/my/mycelium/package.nix
+++ b/pkgs/by-name/my/mycelium/package.nix
@@ -5,6 +5,7 @@
 , openssl
 , darwin
 , nixosTests
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,7 +39,10 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_DIR = "${lib.getDev openssl}";
   };
 
-  passthru.tests = { inherit (nixosTests) mycelium; };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) mycelium; };
+  };
 
   meta = with lib; {
     description = "End-2-end encrypted IPv6 overlay network";
