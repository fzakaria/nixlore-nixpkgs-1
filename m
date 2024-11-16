From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] act: add updateScript
Date: Sat, 16 Nov 2024 05:42:42 +0000
Message-ID: <356372.patch.25d2577bebfd@nixpkgs.nixlore.dev>
In-Reply-To: <356372@nixpkgs.nixlore.dev>
References: <356372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356372/commits/25d2577bebfd7dfaa50d495993907ca46f408b7e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/act/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/act/package.nix b/pkgs/by-name/ac/act/package.nix
index 9e26c99508b8..9351d7eb1e95 100644
--- a/pkgs/by-name/ac/act/package.nix
+++ b/pkgs/by-name/ac/act/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   testers,
+  nix-update-script,
   act,
 }:
 
@@ -30,8 +31,12 @@ buildGoModule {
     "-X main.version=${version}"
   ];
 
-  passthru.tests.version = testers.testVersion {
-    package = act;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = act;
+    };
+
+    updateScript = nix-update-script { };
   };
 
   meta = {
