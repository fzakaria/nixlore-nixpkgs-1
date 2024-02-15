From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] sitespeed-io: add `passthru.updateScript`
Date: Thu, 15 Feb 2024 01:02:32 +0000
Message-ID: <288928.patch.82f3ee85d50d@nixpkgs.nixlore.dev>
In-Reply-To: <288928@nixpkgs.nixlore.dev>
References: <288928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288928/commits/82f3ee85d50d7ec778fdb1b62e1bf741e2309fc8
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package lacks maintainance.
Likely due to the past build failures.

Let's try adding a confirmed working updateScript based on nix-update,
so potential automations are able to pick this up easier.
---
 pkgs/tools/networking/sitespeed-io/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/networking/sitespeed-io/default.nix b/pkgs/tools/networking/sitespeed-io/default.nix
index 5d9cd8112608..70553fac2a14 100644
--- a/pkgs/tools/networking/sitespeed-io/default.nix
+++ b/pkgs/tools/networking/sitespeed-io/default.nix
@@ -9,6 +9,7 @@
 , procps
 , python3
 , xorg
+, nix-update-script
 
 # chromedriver is more efficient than geckodriver, but is available on less platforms.
 
@@ -81,6 +82,10 @@ buildNpmPackage rec {
         ${lib.optionalString (withFirefox && !withChromium) "--add-flags '-b firefox'"}
     '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "An open source tool that helps you monitor, analyze and optimize your website speed and performance";
     homepage = "https://sitespeed.io";
