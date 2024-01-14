From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] distribution: update repo owner and meta
Date: Sun, 14 Jan 2024 11:26:09 +0000
Message-ID: <280911.patch.77a81b7c8c87@nixpkgs.nixlore.dev>
In-Reply-To: <280911@nixpkgs.nixlore.dev>
References: <280911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280911/commits/77a81b7c8c870428897f5b765e40fa50f2263c59
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distribution/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 68e637cd1e45..64c04ebaefdb 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -9,7 +9,7 @@ buildGoModule rec {
   version = "3.0.0-alpha.1";
 
   src = fetchFromGitHub {
-    owner = "docker";
+    owner = "distribution";
     repo = "distribution";
     rev = "v${version}";
     hash = "sha256-reguAtBkEC9OMUTdCtFY6l0fkk28VoA0IlPcQ0sz84I=";
@@ -39,9 +39,18 @@ buildGoModule rec {
   ];
 
   meta = with lib; {
-    description = "Docker toolset to pack, ship, store, and deliver content";
+    description = "Toolkit to pack, ship, store, and deliver container content";
+    longDescription = ''
+      Distribution is a Open Source Registry implementation for storing and distributing container
+      images and other content using the OCI Distribution Specification. The goal of this project
+      is to provide a simple, secure, and scalable base for building a large scale registry solution
+      or running a simple private registry.
+    '';
+    homepage = "https://distribution.github.io/distribution/";
+    changelog = "https://github.com/distribution/distribution/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = [];
+    maintainers = [ ];
+    mainProgram = "registry";
     platforms = platforms.unix;
   };
 }
