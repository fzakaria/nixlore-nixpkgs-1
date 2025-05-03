From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cargo-seek: add `versionCheckDontIgnoreEnvironment = true;`
Date: Sat, 03 May 2025 17:30:15 +0000
Message-ID: <403971.patch.d28271d7ef04@nixpkgs.nixlore.dev>
In-Reply-To: <403971@nixpkgs.nixlore.dev>
References: <403971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403971/commits/d28271d7ef04ec3caad2e9a244c2eb06ea48bd7a
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-seek/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-seek/package.nix b/pkgs/by-name/ca/cargo-seek/package.nix
index 6c4fa885f51d..e3f44a9c565f 100644
--- a/pkgs/by-name/ca/cargo-seek/package.nix
+++ b/pkgs/by-name/ca/cargo-seek/package.nix
@@ -5,6 +5,7 @@
   openssl,
   pkg-config,
   rustPlatform,
+  versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
@@ -30,13 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   doInstallCheck = true;
-  nativeInstallCheckInputs = [ writableTmpDirAsHomeHook ];
-  # We cannot use `versionCheckHook` here since access to the $HOME directory is required.
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/cargo-seek --version | grep "${finalAttrs.version}"
-    runHook postInstallCheck
-  '';
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+  versionCheckProgramArg = "--version";
+  versionCheckDontIgnoreEnvironment = true;
 
   passthru.updateScript = nix-update-script { };
 
