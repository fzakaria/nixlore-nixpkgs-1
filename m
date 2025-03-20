From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ticker: init passthru.tests.version
Date: Thu, 20 Mar 2025 22:17:19 +0000
Message-ID: <391684.patch.78eb1a5dfc02@nixpkgs.nixlore.dev>
In-Reply-To: <391684@nixpkgs.nixlore.dev>
References: <391684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391684/commits/78eb1a5dfc0289ff14b22a39b3fa2c2fda4a96ef
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/ticker/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ti/ticker/package.nix b/pkgs/by-name/ti/ticker/package.nix
index d1bcfe083993..3258aba4bd4f 100644
--- a/pkgs/by-name/ti/ticker/package.nix
+++ b/pkgs/by-name/ti/ticker/package.nix
@@ -2,6 +2,8 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  ticker,
+  testers,
 }:
 
 buildGoModule rec {
@@ -26,6 +28,12 @@ buildGoModule rec {
   # Tests require internet
   doCheck = false;
 
+  passthru.tests.version = testers.testVersion {
+    package = ticker;
+    command = "ticker --version";
+    inherit version;
+  };
+
   meta = with lib; {
     description = "Terminal stock ticker with live updates and position tracking";
     homepage = "https://github.com/achannarasappa/ticker";
