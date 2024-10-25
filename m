From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.powerdevil: Add ddcutil as build input
Date: Fri, 25 Oct 2024 19:03:51 +0000
Message-ID: <351250.patch.cb08d30fca28@nixpkgs.nixlore.dev>
In-Reply-To: <351250@nixpkgs.nixlore.dev>
References: <351250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351250/commits/cb08d30fca28b835e5f03a9707bf8bec7340aeac
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables brightness control over DDC/CI for external monitors.
---
 pkgs/kde/plasma/powerdevil/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/powerdevil/default.nix b/pkgs/kde/plasma/powerdevil/default.nix
index 8326dcaad041..ae2b56a004f2 100644
--- a/pkgs/kde/plasma/powerdevil/default.nix
+++ b/pkgs/kde/plasma/powerdevil/default.nix
@@ -1,11 +1,15 @@
 {
   mkKdeDerivation,
   pkg-config,
+  ddcutil,
   qtwayland,
 }:
 mkKdeDerivation {
   pname = "powerdevil";
 
   extraNativeBuildInputs = [ pkg-config ];
-  extraBuildInputs = [ qtwayland ];
+  extraBuildInputs = [
+    ddcutil
+    qtwayland
+  ];
 }
