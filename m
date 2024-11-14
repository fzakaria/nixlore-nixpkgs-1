From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gtk3, gtk4: ensure that at least one backend is enabled
Date: Thu, 14 Nov 2024 15:56:36 +0000
Message-ID: <355930.patch.b569f6b1e0ea@nixpkgs.nixlore.dev>
In-Reply-To: <355930@nixpkgs.nixlore.dev>
References: <355930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355930/commits/b569f6b1e0ea8c1e21afdd58dbbd8221bf54a972
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 8 ++++++++
 pkgs/development/libraries/gtk/4.x.nix | 8 ++++++++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 24638ead9154..d0c83cb2d40b 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -51,6 +51,14 @@
 , testers
 }:
 
+assert lib.assertMsg (builtins.any (x: x) [
+  stdenv.hostPlatform.isDarwin
+  stdenv.hostPlatform.isWindows
+  broadwaySupport
+  waylandSupport
+  x11Support
+]) "At least one backend must be enabled";
+
 let
 
   gtkCleanImmodulesCache = substituteAll {
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index a625a6829aee..445f5ee1f35c 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -58,6 +58,14 @@
 , darwinMinVersionHook
 }:
 
+assert lib.assertMsg (!builtins.any (x: x) [
+  stdenv.hostPlatform.isDarwin
+  stdenv.hostPlatform.isWindows
+  broadwaySupport
+  waylandSupport
+  x11Support
+]) "At least one backend must be enabled";
+
 let
 
   gtkCleanImmodulesCache = substituteAll {
