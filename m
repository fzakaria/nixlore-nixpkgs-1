From: "Jennifer Graul" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [24.11] zammad: apply fix for ZAA-2024-05
Date: Sun, 12 Jan 2025 20:15:17 +0000
Message-ID: <373275.patch.2b09c23c0614@nixpkgs.nixlore.dev>
In-Reply-To: <373275@nixpkgs.nixlore.dev>
References: <373275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373275/commits/2b09c23c0614dcd942db03119e82d44d064b2426
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/misc/zammad/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
index 489308d44392..a6c36063e431 100644
--- a/pkgs/applications/networking/misc/zammad/default.nix
+++ b/pkgs/applications/networking/misc/zammad/default.nix
@@ -4,6 +4,7 @@
   nixosTests,
   fetchFromGitHub,
   fetchYarnDeps,
+  fetchpatch2,
   applyPatches,
   bundlerEnv,
   defaultGemConfig,
@@ -32,6 +33,12 @@ let
 
     patches = [
       ./fix-sendmail-location.diff
+      # patch for ZAA-2024-05
+      (fetchpatch2 {
+        name = "ZAA-2024-05.patch";
+        url = "https://github.com/zammad/zammad/commit/880049b555c0aeb65e6413c513a44557b1c3df12.diff";
+        hash = "sha256-OZkeINcN9h4cp6uadpdTdKkEP4XX2gB0G5u9Es4Uabg=";
+      })
     ];
 
     postPatch = ''
