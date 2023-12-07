From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] top-level/config: Add module types for insecure packages
Date: Thu, 07 Dec 2023 13:45:44 +0000
Message-ID: <272686.patch.463184ee9a6b@nixpkgs.nixlore.dev>
In-Reply-To: <272686@nixpkgs.nixlore.dev>
References: <272686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272686/commits/463184ee9a6b8ac05931dd60550cb793de791ffa
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows proper merging, especially with the next commit in mind.
---
 pkgs/top-level/config.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index aa3a235553ef..89b8c3ede96d 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -117,6 +117,23 @@ let
       '';
     };
 
+    permittedInsecurePackages = mkOption {
+      type = types.listOf types.singleLineStr;
+      description = lib.mdDoc ''
+        List of packages don't fail the evaluation when marked insecure.
+
+        This option is ignored when `allowInsecurePredicate` is set.
+      '';
+    };
+
+    allowInsecurePredicate = mkOption {
+      type = types.functionTo types.bool;
+      description = lib.mdDoc ''
+        A function that is called with the name of each insecure package and
+        that has to return whether the insecure package should be allowed or not.
+      '';
+    };
+
     cudaSupport = mkMassRebuild {
       type = types.bool;
       default = false;
