From: "Alex Bartley Nees" <alexbartleynees@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hey: 0.1.4 -> 0.1.5
Date: Fri, 11 Dec 2026 21:44:49 +0000
Message-ID: <601039.patch.84b3b9363544@nixpkgs.nixlore.dev>
In-Reply-To: <601039@nixpkgs.nixlore.dev>
References: <601039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601039/commits/84b3b9363544a8fde9b5694632ee93dacce8a6d1
X-GitHub-Login: alex-bartleynees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source removed vendor directory, vendor hash was now required to build

- add vendor hash
- fetch by tag instead of rev
- add passthru.updateScript
- add meta.changelog

Changelog: https://github.com/rakyll/hey/releases/tag/v0.1.5
---
 pkgs/by-name/he/hey/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hey/package.nix b/pkgs/by-name/he/hey/package.nix
index e09d60c23013..ab64482db54f 100644
--- a/pkgs/by-name/he/hey/package.nix
+++ b/pkgs/by-name/he/hey/package.nix
@@ -2,25 +2,30 @@
   buildGoModule,
   lib,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "hey";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "rakyll";
     repo = "hey";
-    rev = "v${finalAttrs.version}";
-    sha256 = "0gsdksrzlwpba14a43ayyy41l1hxpw4ayjpvqyd4ycakddlkvgzb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fF3N/jDzpMFu6kXuHFDNaIjhFWJQWZAmZp5UTtMUmoU=";
   };
 
-  vendorHash = null;
+  vendorHash = "sha256-7lDArYNtCezHFijx1nr8+cF+10rLj67KuqjzdfCKXJ4=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "HTTP load generator, ApacheBench (ab) replacement";
     homepage = "https://github.com/rakyll/hey";
+    changelog = "https://github.com/rakyll/hey/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alex-bartleynees ];
     mainProgram = "hey";
   };
 })
