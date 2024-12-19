From: "Nabeen Tiwaree" <nabeen0x01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/rw/rwalk/package.nix
Date: Thu, 19 Dec 2024 16:15:29 +0000
Message-ID: <366586.patch.dc3a0821fe3a@nixpkgs.nixlore.dev>
In-Reply-To: <366586@nixpkgs.nixlore.dev>
References: <366586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366586/commits/dc3a0821fe3a906bf49df2934cb691b072e2f4be
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/rw/rwalk/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rw/rwalk/package.nix b/pkgs/by-name/rw/rwalk/package.nix
index fdfee841305f..3a6f657f94ea 100644
--- a/pkgs/by-name/rw/rwalk/package.nix
+++ b/pkgs/by-name/rw/rwalk/package.nix
@@ -25,15 +25,20 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs =
-    [
-      openssl
-    ];
+  buildInputs = [
+    openssl
+  ];
 
   env = {
     OPENSSL_NO_VENDOR = true;
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   meta = {
     description = "Blazingly fast web directory scanner written in Rust";
     homepage = "https://github.com/cestef/rwalk";
