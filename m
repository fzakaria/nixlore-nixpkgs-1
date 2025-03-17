From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glance: use finalAttrs pattern
Date: Mon, 17 Mar 2025 16:23:57 +0000
Message-ID: <390711.patch.e7fe9fdb0a16@nixpkgs.nixlore.dev>
In-Reply-To: <390711@nixpkgs.nixlore.dev>
References: <390711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390711/commits/e7fe9fdb0a1625e802094dc4b7481ae9c544e452
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glance/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glance/package.nix b/pkgs/by-name/gl/glance/package.nix
index 35de42046d4d..8b396f77343f 100644
--- a/pkgs/by-name/gl/glance/package.nix
+++ b/pkgs/by-name/gl/glance/package.nix
@@ -6,14 +6,14 @@
   nixosTests,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "glance";
   version = "0.7.7";
 
   src = fetchFromGitHub {
     owner = "glanceapp";
     repo = "glance";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HFF1qiruz1SM9+g3xOKawuGmLzdYUUt3DnMRwjobVN4=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X github.com/glanceapp/glance/internal/glance.buildVersion=${version}"
+    "-X github.com/glanceapp/glance/internal/glance.buildVersion=${finalAttrs.version}"
   ];
 
   excludedPackages = [ "scripts/build-and-ship" ];
@@ -36,7 +36,7 @@ buildGoModule rec {
 
   meta = {
     homepage = "https://github.com/glanceapp/glance";
-    changelog = "https://github.com/glanceapp/glance/releases/tag/v${version}";
+    changelog = "https://github.com/glanceapp/glance/releases/tag/v${finalAttrs.version}";
     description = "Self-hosted dashboard that puts all your feeds in one place";
     mainProgram = "glance";
     license = lib.licenses.agpl3Only;
@@ -45,4 +45,4 @@ buildGoModule rec {
       defelo
     ];
   };
-}
+})
