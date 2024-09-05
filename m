From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] waydroid: set updateScript
Date: Thu, 05 Sep 2024 19:47:01 +0000
Message-ID: <339882.patch.c3ff808266ea@nixpkgs.nixlore.dev>
In-Reply-To: <339882@nixpkgs.nixlore.dev>
References: <339882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339882/commits/c3ff808266eaa9deb764d28b586b9d45cd2e82ed
X-GitHub-Login: eclairevoyant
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
