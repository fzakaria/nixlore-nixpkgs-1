From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] adminerneo: 4.13 -> 4.14
Date: Thu, 20 Feb 2025 08:33:34 +0000
Message-ID: <383598.patch.542e9227b73c@nixpkgs.nixlore.dev>
In-Reply-To: <383598@nixpkgs.nixlore.dev>
References: <383598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383598/commits/542e9227b73c084876ec2f4ab6be03c965deb543
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/adminerneo/adminerneo/releases/tag/v4.14
Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 pkgs/by-name/ad/adminerneo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adminerneo/package.nix b/pkgs/by-name/ad/adminerneo/package.nix
index 86ff8a298b1e..83314d2070d5 100644
--- a/pkgs/by-name/ad/adminerneo/package.nix
+++ b/pkgs/by-name/ad/adminerneo/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "adminerneo";
-  version = "4.13";
+  version = "4.14";
 
   src = fetchFromGitHub {
     owner = "adminerneo";
     repo = "adminerneo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7kSQl4Ch9S+680FZBsO6ynsyF1GCkT8BPpBONmeJF9U=";
+    hash = "sha256-GxkITh6Hh7E6qKEsCYs8M1xLeCbdI1WQqM1Zjdb6BVE=";
   };
 
   nativeBuildInputs = [
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir $out
-    cp temp/adminer-${finalAttrs.version}.php $out/adminer.php
+    cp export/adminer-${finalAttrs.version}.php $out/adminer.php
     cp ${./index.php} $out/index.php
 
     ${lib.optionalString (theme != null) ''
