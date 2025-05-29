From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switcheroo: 2.2.0 -> 2.4.0
Date: Thu, 29 May 2025 10:35:20 +0000
Message-ID: <412046.patch.49a982c12c7d@nixpkgs.nixlore.dev>
In-Reply-To: <412046@nixpkgs.nixlore.dev>
References: <412046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412046/commits/49a982c12c7db0f93ec0ca37211a1197fe898cd2
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/adhami3310/Switcheroo/-/compare/v2.2.0..v2.4.0

Changelog: https://gitlab.com/adhami3310/Switcheroo/-/releases/v2.4.0
---
 pkgs/by-name/sw/switcheroo/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
index cb6199997e44..1cbae16e2de5 100644
--- a/pkgs/by-name/sw/switcheroo/package.nix
+++ b/pkgs/by-name/sw/switcheroo/package.nix
@@ -20,19 +20,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "switcheroo";
-  version = "2.2.0";
+  version = "2.4.0";
 
   src = fetchFromGitLab {
     owner = "adhami3310";
     repo = "Switcheroo";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-AwecOA8HWGimhQyCEG3Z3hhwa9RVWssykUXsdvqqs9U=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wzMN5oHc9xRrFVT+Y8sXcctSYAfJhGE7B07oOc6VUZM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    src = finalAttrs.src;
-    name = "switcheroo-${finalAttrs.version}";
-    hash = "sha256-Ose1gx6vwKZCdtMDkyM9Y+f6wt7VDKTI3Wc7kep1428=";
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-v7cl4SbQut6ZGmsHDbfV6ccE0A31TCej203S13q9Rco=";
   };
 
   nativeBuildInputs = [
