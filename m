From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wstunnel: adapt to new darwin sdk pattern
Date: Sat, 09 Nov 2024 00:38:36 +0000
Message-ID: <354648.patch.4185e95891ac@nixpkgs.nixlore.dev>
In-Reply-To: <354648@nixpkgs.nixlore.dev>
References: <354648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354648/commits/4185e95891ac734cda1d3e8cc7bc75f1265b6270
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wstunnel/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ws/wstunnel/package.nix b/pkgs/by-name/ws/wstunnel/package.nix
index 12ab4cbf9040..5776a400be80 100644
--- a/pkgs/by-name/ws/wstunnel/package.nix
+++ b/pkgs/by-name/ws/wstunnel/package.nix
@@ -6,7 +6,6 @@
   nixosTests,
   nix-update-script,
   versionCheckHook,
-  darwin,
 }:
 
 let
@@ -32,9 +31,6 @@ rustPlatform.buildRustPackage {
   };
 
   nativeBuildInputs = [ versionCheckHook ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.apple_sdk.frameworks.CoreServices
-  ];
 
   doInstallCheck = true;
 
