From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-atmosphere: switch to versionCheckHook
Date: Sun, 29 Dec 2024 03:43:40 +0000
Message-ID: <368987.patch.fd63a22129a2@nixpkgs.nixlore.dev>
In-Reply-To: <368987@nixpkgs.nixlore.dev>
References: <368987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368987/commits/fd63a22129a25c6286bdd4edd019430a87ef035f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stardust-xr-atmosphere/package.nix     | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
index ca6df5a18cc2..a1fdbd8e727e 100644
--- a/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
+++ b/pkgs/by-name/st/stardust-xr-atmosphere/package.nix
@@ -2,8 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
-  testers,
-  stardust-xr-atmosphere,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -26,15 +25,14 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  passthru = {
-    tests.versionTest = testers.testVersion {
-      package = stardust-xr-atmosphere;
-      command = "atmosphere --version";
-      version = "stardust-xr-atmosphere 0.4.0";
-    };
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=branch" ];
-    };
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
   };
 
   meta = {
