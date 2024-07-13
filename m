From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lazygit: format with nixfmt-rfc-style
Date: Sat, 13 Jul 2024 07:42:23 +0000
Message-ID: <326750.patch.606f9e487833@nixpkgs.nixlore.dev>
In-Reply-To: <326750@nixpkgs.nixlore.dev>
References: <326750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326750/commits/606f9e487833b0fafdd867aaffa9229f96e75741
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazygit/package.nix | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/la/lazygit/package.nix b/pkgs/by-name/la/lazygit/package.nix
index b5f1d5d4a64e..98bb863350f5 100644
--- a/pkgs/by-name/la/lazygit/package.nix
+++ b/pkgs/by-name/la/lazygit/package.nix
@@ -1,5 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub, lazygit, testers }:
-
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  lazygit,
+  testers,
+}:
 buildGoModule rec {
   pname = "lazygit";
   version = "0.42.0";
@@ -14,18 +19,24 @@ buildGoModule rec {
   vendorHash = null;
   subPackages = [ "." ];
 
-  ldflags = [ "-X main.version=${version}" "-X main.buildSource=nix" ];
+  ldflags = [
+    "-X main.version=${version}"
+    "-X main.buildSource=nix"
+  ];
 
-  passthru.tests.version = testers.testVersion {
-    package = lazygit;
-  };
+  passthru.tests.version = testers.testVersion { package = lazygit; };
 
   meta = with lib; {
     description = "Simple terminal UI for git commands";
     homepage = "https://github.com/jesseduffield/lazygit";
     changelog = "https://github.com/jesseduffield/lazygit/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ Br1ght0ne equirosa paveloom starsep ];
+    maintainers = with maintainers; [
+      Br1ght0ne
+      equirosa
+      paveloom
+      starsep
+    ];
     mainProgram = "lazygit";
   };
 }
