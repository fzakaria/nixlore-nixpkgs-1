From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] komac: add updateScript
Date: Tue, 15 Oct 2024 20:27:29 +0000
Message-ID: <348876.patch.96562536ca9a@nixpkgs.nixlore.dev>
In-Reply-To: <348876@nixpkgs.nixlore.dev>
References: <348876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348876/commits/96562536ca9a60ad69b1fe3cc6bc8a9208f31110
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komac/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/komac/package.nix b/pkgs/by-name/ko/komac/package.nix
index 44b490516d2c..efa648804f35 100644
--- a/pkgs/by-name/ko/komac/package.nix
+++ b/pkgs/by-name/ko/komac/package.nix
@@ -11,6 +11,7 @@
   dbus,
   zstd,
   versionCheckHook,
+  nix-update-script,
 }:
 
 let
@@ -52,11 +53,15 @@ rustPlatform.buildRustPackage {
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/komac";
 
-  passthru.tests.version = testers.testVersion {
-    inherit version;
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit version;
 
-    package = komac;
-    command = "komac --version";
+      package = komac;
+      command = "komac --version";
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
