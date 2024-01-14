From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] distribution: add version test
Date: Sun, 14 Jan 2024 11:26:10 +0000
Message-ID: <280911.patch.66c729f19141@nixpkgs.nixlore.dev>
In-Reply-To: <280911@nixpkgs.nixlore.dev>
References: <280911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280911/commits/66c729f19141027233b320617b22f6ddb53900b2
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/distribution/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/di/distribution/package.nix b/pkgs/by-name/di/distribution/package.nix
index 64c04ebaefdb..9ade1080e3e2 100644
--- a/pkgs/by-name/di/distribution/package.nix
+++ b/pkgs/by-name/di/distribution/package.nix
@@ -2,6 +2,8 @@
 , buildGoModule
 , fetchFromGitHub
 , fetchpatch
+, testers
+, distribution
 }:
 
 buildGoModule rec {
@@ -38,6 +40,13 @@ buildGoModule rec {
     "-skip=^TestHTTPChecker$|^TestInMemoryDriverSuite$"
   ];
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = distribution;
+      version = "v${version}";
+    };
+  };
+
   meta = with lib; {
     description = "Toolkit to pack, ship, store, and deliver container content";
     longDescription = ''
