From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yarn: add passthru.updateScript
Date: Mon, 08 Apr 2024 23:57:36 +0000
Message-ID: <302696.patch.8c29b8d726bc@nixpkgs.nixlore.dev>
In-Reply-To: <302696@nixpkgs.nixlore.dev>
References: <302696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302696/commits/8c29b8d726bc0e6dbaef1c6cf0439e8af3d1d307
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/yarn/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/yarn/default.nix b/pkgs/development/tools/yarn/default.nix
index 605ae1cb25eb..9d95676ec2ce 100644
--- a/pkgs/development/tools/yarn/default.nix
+++ b/pkgs/development/tools/yarn/default.nix
@@ -4,6 +4,7 @@
 , nodejs
 , stdenvNoCC
 , testers
+, gitUpdater
 , withNode ? true
 }:
 
@@ -38,6 +39,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     tests.version = lib.optionalAttrs withNode (testers.testVersion {
       package = finalAttrs.finalPackage;
     });
+
+    updateScript = gitUpdater {
+      url = "https://github.com/yarnpkg/yarn.git";
+      rev-prefix = "v";
+    };
   };
 
   meta = with lib; {
