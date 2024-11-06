From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pinact: add updateScript
Date: Wed, 06 Nov 2024 11:56:18 +0000
Message-ID: <353998.patch.9476d9bfc266@nixpkgs.nixlore.dev>
In-Reply-To: <353998@nixpkgs.nixlore.dev>
References: <353998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353998/commits/9476d9bfc2667a8bd6f76b28329dd4c599d27337
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinact/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
index 0e39b2208bee..8e72aa925dc5 100644
--- a/pkgs/by-name/pi/pinact/package.nix
+++ b/pkgs/by-name/pi/pinact/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   buildGoModule,
   testers,
+  nix-update-script,
   pinact,
 }:
 
@@ -23,8 +24,12 @@ buildGoModule {
 
   doCheck = true;
 
-  passthru.tests.version = testers.testVersion {
-    package = pinact;
+  passthru = {
+    tests.version = testers.testVersion {
+      package = pinact;
+    };
+
+    updateScript = nix-update-script { };
   };
 
   ldflags = [
