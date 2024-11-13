From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildXenPackage: inherit everything from the top-level lib attribute
Date: Wed, 13 Nov 2024 17:08:39 +0000
Message-ID: <355708.patch.a92df8c9b64b@nixpkgs.nixlore.dev>
In-Reply-To: <355708@nixpkgs.nixlore.dev>
References: <355708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355708/commits/a92df8c9b64b745dc1d75d5157a990b1235efcb5
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/build-support/xen/default.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/xen/default.nix b/pkgs/build-support/xen/default.nix
index fa40fdc6d066..fa9feea91eae 100644
--- a/pkgs/build-support/xen/default.nix
+++ b/pkgs/build-support/xen/default.nix
@@ -71,17 +71,21 @@
 }:
 
 let
-  inherit (lib.meta) getExe';
-  inherit (lib.lists) optional optionals;
-  inherit (lib.systems.inspect.patterns) isLinux isAarch64;
-  inherit (lib) teams;
-  inherit (lib.strings)
+  inherit (lib)
     enableFeature
+    getExe'
+    licenses
     makeSearchPathOutput
+    optional
     optionalString
+    optionals
+    systems
+    teams
     versionOlder
+    warn
     ;
-  inherit (lib.licenses)
+  inherit (systems.inspect.patterns) isLinux isAarch64;
+  inherit (licenses)
     cc-by-40
     gpl2Only
     lgpl21Only
