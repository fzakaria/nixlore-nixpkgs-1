From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cyme: prefer versionCheckHook rather than testers.testVersion
Date: Mon, 24 Feb 2025 12:39:29 +0000
Message-ID: <384754.patch.a5ac07cf83c6@nixpkgs.nixlore.dev>
In-Reply-To: <384754@nixpkgs.nixlore.dev>
References: <384754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384754/commits/a5ac07cf83c644b8442dabb4c764cdd1c48e1545
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/bd352cd67834c983d69adf4080d225dbe28f99ba/doc/stdenv/passthru.chapter.md?plain=1#L84
---
 pkgs/by-name/cy/cyme/package.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
index 19e9ed29a3fb..32920643c9c9 100644
--- a/pkgs/by-name/cy/cyme/package.nix
+++ b/pkgs/by-name/cy/cyme/package.nix
@@ -6,9 +6,8 @@
   stdenv,
   darwin,
   libusb1,
+  versionCheckHook,
   nix-update-script,
-  testers,
-  cyme,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,12 +46,14 @@ rustPlatform.buildRustPackage rec {
       "--skip=test_run"
     ];
 
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion {
-      package = cyme;
-    };
-  };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/tuna-f1sh/cyme";
