From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sydbox: add version test
Date: Fri, 22 Nov 2024 06:14:05 +0000
Message-ID: <358071.patch.f4b2f27babc4@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071/commits/f4b2f27babc4b4dbd000e67374656538be81cc93
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d02439295ca7d8c453d6e047cedfde1046c23913)
---
 pkgs/by-name/sy/sydbox/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 7d38dd72debb..236ac53adc33 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -7,6 +7,8 @@
   pkg-config,
   rustPlatform,
   scdoc,
+  sydbox,
+  testers,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -64,6 +66,11 @@ rustPlatform.buildRustPackage rec {
   '';
 
   passthru = {
+    tests.version = testers.testVersion {
+      package = sydbox;
+      command = "syd -V";
+    };
+
     updateScript = nix-update-script { };
   };
 
