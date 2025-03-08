From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] iwe: fix updateScript
Date: Sat, 08 Mar 2025 01:19:17 +0000
Message-ID: <388105.patch.0e54d4711178@nixpkgs.nixlore.dev>
In-Reply-To: <388105@nixpkgs.nixlore.dev>
References: <388105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388105/commits/0e54d47111781307a70f2345bc4c98f8f84aa49f
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwe/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/iw/iwe/package.nix b/pkgs/by-name/iw/iwe/package.nix
index db1b43c5ef0c..5ed5cd1e8a95 100644
--- a/pkgs/by-name/iw/iwe/package.nix
+++ b/pkgs/by-name/iw/iwe/package.nix
@@ -28,7 +28,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^iwe-v(.*)$"
+    ];
+  };
 
   meta = {
     description = "Personal knowledge management system (editor plugin & command line utility)";
