From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: fix update script
Date: Fri, 11 Dec 2026 19:35:18 +0000
Message-ID: <600975.patch.6226916fa16a@nixpkgs.nixlore.dev>
In-Reply-To: <600975@nixpkgs.nixlore.dev>
References: <600975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600975/commits/6226916fa16af91fca91403853e5afcbac506783
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 18337a6f1adf..e3d59660b148 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -74,7 +74,12 @@ buildGoModule (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=v(3+.[0-9]+.[0-9])"
+    ];
+  };
 
   meta = {
     description = "GitOps delivery tool";
