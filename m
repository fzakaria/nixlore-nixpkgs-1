From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf: fix update script
Date: Fri, 11 Dec 2026 19:35:18 +0000
Message-ID: <600975.patch.586d67b11928@nixpkgs.nixlore.dev>
In-Reply-To: <600975@nixpkgs.nixlore.dev>
References: <600975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600975/commits/586d67b119280a99978a50affb995ad9efe508c2
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/werf/package.nix b/pkgs/by-name/we/werf/package.nix
index 18337a6f1adf..3b9a6723daaf 100644
--- a/pkgs/by-name/we/werf/package.nix
+++ b/pkgs/by-name/we/werf/package.nix
@@ -74,7 +74,12 @@ buildGoModule (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--use-github-releases"
+      "--version-regex=v(3\\.\\d+\\.\\d+)"
+    ];
+  };
 
   meta = {
     description = "GitOps delivery tool";
