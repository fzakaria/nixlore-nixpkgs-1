From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sydbox: add version test
Date: Sun, 17 Nov 2024 20:05:25 +0000
Message-ID: <356793.patch.d02439295ca7@nixpkgs.nixlore.dev>
In-Reply-To: <356793@nixpkgs.nixlore.dev>
References: <356793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356793/commits/d02439295ca7d8c453d6e047cedfde1046c23913
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
