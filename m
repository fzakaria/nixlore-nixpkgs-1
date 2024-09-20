From: "Saturn745" <gitcommits.8lvon@passinbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: 0.29.3 -> 0.29.4
Date: Fri, 20 Sep 2024 13:43:43 +0000
Message-ID: <343270.patch.9098c0ad9fc4@nixpkgs.nixlore.dev>
In-Reply-To: <343270@nixpkgs.nixlore.dev>
References: <343270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343270/commits/9098c0ad9fc427be0ffc6787628c1c0941c17c40
X-GitHub-Login: Saturn745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change back to buildGoModule and override it
---
 pkgs/tools/networking/netbird/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix           | 1 +
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/netbird/default.nix b/pkgs/tools/networking/netbird/default.nix
index ea111db6d89e..18e16956724d 100644
--- a/pkgs/tools/networking/netbird/default.nix
+++ b/pkgs/tools/networking/netbird/default.nix
@@ -2,7 +2,7 @@
 , lib
 , nixosTests
 , nix-update-script
-, buildGo123Module
+, buildGoModule
 , fetchFromGitHub
 , installShellFiles
 , pkg-config
@@ -29,15 +29,15 @@ let
       signal = "netbird-signal";
     };
 in
-buildGo123Module rec {
+buildGoModule rec {
   pname = "netbird";
-  version = "0.29.3";
+  version = "0.29.4";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     rev = "v${version}";
-    hash = "sha256-0KLx3kxXGriKZqyvcLRoz8y4y729ZQVuOKDkm8p2te4=";
+    hash = "sha256-W71CE83r/RcPdBjzfT+FSh72UcKcTmIuagkrC1eaeNk=";
   };
 
   vendorHash = "sha256-CD34U+Z8bUKN0Z4nxIVC+mYDp71Q8q1bmUypRDGgb3U=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c874ee7429e3..8f71d2b0f120 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6516,6 +6516,7 @@ with pkgs;
 
   netbird = callPackage ../tools/networking/netbird {
     inherit (darwin.apple_sdk_11_0.frameworks) Cocoa IOKit Kernel UserNotifications WebKit;
+    buildGoModule = buildGo123Module;
   };
 
   netbird-ui = netbird.override {
