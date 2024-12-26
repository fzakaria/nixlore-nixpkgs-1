From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cook-framework: use tag in src, add updater
Date: Thu, 26 Dec 2024 03:05:45 +0000
Message-ID: <368237.patch.7de2a23f8ce7@nixpkgs.nixlore.dev>
In-Reply-To: <368237@nixpkgs.nixlore.dev>
References: <368237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368237/commits/7de2a23f8ce7aa2b3b0f08db481ea7feec4e4447
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/co/cook-framework/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cook-framework/package.nix b/pkgs/by-name/co/cook-framework/package.nix
index 8d8591750945..67ba2c727d56 100644
--- a/pkgs/by-name/co/cook-framework/package.nix
+++ b/pkgs/by-name/co/cook-framework/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  gitUpdater,
 }:
 
 buildGoModule rec {
@@ -11,7 +12,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "glitchedgitz";
     repo = "cook";
-    rev = "refs/tags/v${version}";
+    tag = "v${version}";
     hash = "sha256-DK0kbvM11t64nGkrzThZgSruHTCHAPP374YPWmoM50g=";
   };
 
@@ -21,6 +22,8 @@ buildGoModule rec {
 
   doCheck = false; # uses network to fetch data sources
 
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
   meta = {
     description = "Wordlist generator, splitter, merger, finder, saver for security researchers, bug bounty and hackers";
     homepage = "https://github.com/glitchedgitz/cook";
