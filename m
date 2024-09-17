From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use recommended version check
Date: Tue, 17 Sep 2024 03:00:24 +0000
Message-ID: <342435.patch.139cb739fd98@nixpkgs.nixlore.dev>
In-Reply-To: <342435@nixpkgs.nixlore.dev>
References: <342435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342435/commits/139cb739fd98f62245c2c9ca45d1c0fb33ed47e3
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/sq/sqruff/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqruff/package.nix b/pkgs/by-name/sq/sqruff/package.nix
index 03f54d3f6e56..d1c9343296ef 100644
--- a/pkgs/by-name/sq/sqruff/package.nix
+++ b/pkgs/by-name/sq/sqruff/package.nix
@@ -7,8 +7,7 @@
   darwin,
   rust-jemalloc-sys,
   nix-update-script,
-  testers,
-  sqruff,
+  versionCheckHook,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "sqruff";
@@ -40,9 +39,12 @@ rustPlatform.buildRustPackage rec {
       'config.program.program = "../../target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/sqruff".into();'
   '';
 
+  nativeCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   passthru = {
     updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = sqruff; };
   };
 
   meta = {
