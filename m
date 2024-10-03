From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] waydroid: set updateScript
Date: Thu, 03 Oct 2024 23:00:20 +0000
Message-ID: <346270.patch.6af4b450a798@nixpkgs.nixlore.dev>
In-Reply-To: <346270@nixpkgs.nixlore.dev>
References: <346270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346270/commits/6af4b450a7980a03f29c54f418cad76d85cc4cc1
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/waydroid/package.nix b/pkgs/by-name/wa/waydroid/package.nix
index 2de20c481850..5a7b528ef25b 100644
--- a/pkgs/by-name/wa/waydroid/package.nix
+++ b/pkgs/by-name/wa/waydroid/package.nix
@@ -16,6 +16,7 @@
   wrapGAppsHook3,
   wl-clipboard,
   runtimeShell,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -99,6 +100,8 @@ python3Packages.buildPythonApplication rec {
       --replace '"sh"' '"${runtimeShell}"'
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Container-based approach to boot a full Android system on a regular GNU/Linux system";
     mainProgram = "waydroid";
