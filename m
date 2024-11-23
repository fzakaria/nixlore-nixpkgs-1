From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] txtpbfmt: 0-unstable-2024-06-11 -> 0-unstable-2024-11-12
Date: Sat, 23 Nov 2024 03:03:16 +0000
Message-ID: <358297.patch.f6f10a28199d@nixpkgs.nixlore.dev>
In-Reply-To: <358297@nixpkgs.nixlore.dev>
References: <358297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358297/commits/f6f10a28199d509ec43996e04be73c2e77f35b9f
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tx/txtpbfmt/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tx/txtpbfmt/package.nix b/pkgs/by-name/tx/txtpbfmt/package.nix
index 1831a367c98e..3e2dba38d412 100644
--- a/pkgs/by-name/tx/txtpbfmt/package.nix
+++ b/pkgs/by-name/tx/txtpbfmt/package.nix
@@ -2,17 +2,18 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule {
   pname = "txtpbfmt";
-  version = "0-unstable-2024-06-11";
+  version = "0-unstable-2024-11-12";
 
   src = fetchFromGitHub {
     owner = "protocolbuffers";
     repo = "txtpbfmt";
-    rev = "dedd929c1c222fd4d895cda0e1c87b940262b1f5";
-    hash = "sha256-L9btIjcQ3XMPzUrizoSEJ/Zj2xWphFAka3qtzm2mxP4=";
+    rev = "20d2c9ebc01daa87ca2b7b697a757613012b104d";
+    hash = "sha256-gCGJQldwTa6Lq7Fvc4NAVRpmMs204qeKEsNFEjErTMA=";
   };
 
   vendorHash = "sha256-IdD+R8plU4/e9fQaGSM5hJxyMECb6hED0Qg8afwHKbY=";
@@ -22,11 +23,15 @@ buildGoModule {
     "-w"
   ];
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
     description = "Formatter for text proto files";
     homepage = "https://github.com/protocolbuffers/txtpbfmt";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "txtpbfmt";
   };
 }
