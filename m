From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] waagent: add passthru.tests
Date: Thu, 05 Dec 2024 14:48:19 +0000
Message-ID: <362101.patch.2e1477ddc8de@nixpkgs.nixlore.dev>
In-Reply-To: <362101@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101/commits/2e1477ddc8dec66f198b5fbfc8cd3e5337cae49d
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waagent/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
index 6f5246de6811..f18794ac242f 100644
--- a/pkgs/by-name/wa/waagent/package.nix
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -5,6 +5,7 @@
   python3,
   bash,
   gitUpdater,
+  nixosTests,
 }:
 
 let
@@ -64,8 +65,13 @@ python.pkgs.buildPythonApplication rec {
 
   dontWrapPythonPrograms = false;
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
+  passthru = {
+    tests = {
+      inherit (nixosTests) waagent;
+    };
+    updateScript = gitUpdater {
+      rev-prefix = "v";
+    };
   };
 
   meta = with lib; {
