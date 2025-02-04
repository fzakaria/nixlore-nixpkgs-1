From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nixpkgs: restore `hostPlatform == buildPlatform` support
Date: Tue, 04 Feb 2025 20:37:52 +0000
Message-ID: <379411.patch.56fed621cf38@nixpkgs.nixlore.dev>
In-Reply-To: <379411@nixpkgs.nixlore.dev>
References: <379411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379411/commits/56fed621cf385cf0c2a2d133c6277313f97041dc
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0a19371146130c0e2a402fd0c35f8283b0e81910 removed the ability to compare
`hostPlatform` and `buildPlatform`.
---
 nixos/modules/misc/nixpkgs.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index 166055321193..a087f9249452 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -99,10 +99,7 @@ let
   defaultPkgs =
     if opt.hostPlatform.isDefined then
       let
-        isCross =
-          !(lib.systems.equals (lib.systems.elaborate cfg.buildPlatform) (
-            lib.systems.elaborate cfg.hostPlatform
-          ));
+        isCross = cfg.buildPlatform != cfg.hostPlatform;
         systemArgs =
           if isCross then
             {
@@ -244,8 +241,20 @@ in
       example = {
         system = "x86_64-linux";
       };
-      # Make sure that the final value has all fields for sake of other modules
-      # referring to this.
+      apply =
+        buildPlatform:
+        let
+          elaborated = builtins.mapAttrs (_: lib.systems.elaborate) {
+            inherit (cfg) hostPlatform;
+            inherit buildPlatform;
+          };
+        in
+        # If equivalent to `hostPlatform`, make it actually identical so that `==` can be used
+        # See https://github.com/NixOS/nixpkgs/issues/278001
+        if lib.systems.equals elaborated.hostPlatform elaborated.buildPlatform then
+          cfg.hostPlatform
+        else
+          buildPlatform;
       defaultText = lib.literalExpression ''config.nixpkgs.hostPlatform'';
       description = ''
         Specifies the platform on which NixOS should be built.
