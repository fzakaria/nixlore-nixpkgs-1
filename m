From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trurl: replace testers.testVersion with versionCheckHook
Date: Mon, 12 May 2025 08:32:31 +0000
Message-ID: <406394.patch.663bafb7874e@nixpkgs.nixlore.dev>
In-Reply-To: <406394@nixpkgs.nixlore.dev>
References: <406394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406394/commits/663bafb7874ee3febd4b0e760588d11323dc9af2
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/tr/trurl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/trurl/package.nix b/pkgs/by-name/tr/trurl/package.nix
index 454a63024667..b38e2ad7bd2c 100644
--- a/pkgs/by-name/tr/trurl/package.nix
+++ b/pkgs/by-name/tr/trurl/package.nix
@@ -6,7 +6,7 @@
   python3,
   perl,
   trurl,
-  testers,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,9 +46,9 @@ stdenv.mkDerivation rec {
   nativeCheckInputs = [ python3 ];
   checkTarget = "test";
 
-  passthru.tests.version = testers.testVersion {
-    package = trurl;
-  };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
     description = "Command line tool for URL parsing and manipulation";
