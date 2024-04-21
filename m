From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] argc: format Nix expression with nixfmt (Nix RFC 166)
Date: Sun, 21 Apr 2024 12:47:06 +0000
Message-ID: <305729.patch.1361757956ac@nixpkgs.nixlore.dev>
In-Reply-To: <305729@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729/commits/1361757956ac49b89ec2027a2922f2c7f777efe6
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/argc/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/argc/default.nix b/pkgs/development/tools/argc/default.nix
index 89ee93b1c5d8..0a3a1f393db5 100644
--- a/pkgs/development/tools/argc/default.nix
+++ b/pkgs/development/tools/argc/default.nix
@@ -1,7 +1,8 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, installShellFiles
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -31,7 +32,11 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "argc";
     homepage = "https://github.com/sigoden/argc";
     changelog = "https://github.com/sigoden/argc/releases/tag/v${version}";
-    license = with licenses; [ mit /* or */ asl20 ];
+    license = with licenses; [
+      mit
+      # or
+      asl20
+    ];
     maintainers = with maintainers; [ figsoda ];
   };
 }
