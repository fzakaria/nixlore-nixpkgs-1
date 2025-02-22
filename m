From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lemurs: use versionCheckHook
Date: Sat, 22 Feb 2025 13:30:09 +0000
Message-ID: <384243.patch.b124d8ceaf00@nixpkgs.nixlore.dev>
In-Reply-To: <384243@nixpkgs.nixlore.dev>
References: <384243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384243/commits/b124d8ceaf00e90467f5f2651fb69a28652446df
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lemurs/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index cbb8495a06e5..1f61fc809df0 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -2,11 +2,10 @@
   fetchFromGitHub,
   lib,
   bash,
-  lemurs,
   linux-pam,
   rustPlatform,
   systemdMinimal,
-  testers,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lemurs";
@@ -28,9 +27,8 @@ rustPlatform.buildRustPackage rec {
     systemdMinimal
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = lemurs;
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
   meta = {
     description = "Customizable TUI display/login manager written in Rust";
