From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] goose-cli: update goose-desktop in updateScript
Date: Wed, 02 Dec 2026 09:46:50 +0000
Message-ID: <596523.patch.18e90b6b8f8d@nixpkgs.nixlore.dev>
In-Reply-To: <596523@nixpkgs.nixlore.dev>
References: <596523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596523/commits/18e90b6b8f8d59f558ef93e34d59efcda6f84fa9
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix     | 12 +++++++++++-
 pkgs/by-name/go/goose-desktop/package.nix |  1 +
 2 files changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 7fa7d86e8f5a..84b9d81d47aa 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -15,6 +15,7 @@
   zstd,
   versionCheckHook,
   nix-update-script,
+  _experimental-update-script-combinators,
   llvmPackages,
   makeWrapper,
 
@@ -104,7 +105,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = _experimental-update-script-combinators.sequence [
+    (nix-update-script { })
+    (nix-update-script {
+      attrPath = "goose-desktop";
+      extraArgs = [
+        "--version=skip"
+        "--no-src"
+      ];
+    })
+  ];
 
   meta = {
     description = "Open-source, extensible AI agent that goes beyond code suggestions - install, execute, edit, and test with any LLM";
diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
index 7bd80c154129..712e6a021bde 100644
--- a/pkgs/by-name/go/goose-desktop/package.nix
+++ b/pkgs/by-name/go/goose-desktop/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 3;
+    # Updated by the goose-cli's passthru.updateScript, bump it together with goose-cli
     hash = "sha256-2uXQa1TOiqcsfw49xXi2xo6PSIlxmQe41V42+62YRkw=";
   };
 
