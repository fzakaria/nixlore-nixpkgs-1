From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goat: unstable-2022-08-15 -> 0-unstable-2024-07-31
Date: Thu, 29 Aug 2024 08:50:33 +0000
Message-ID: <338137.patch.1eaba9381c00@nixpkgs.nixlore.dev>
In-Reply-To: <338137@nixpkgs.nixlore.dev>
References: <338137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338137/commits/1eaba9381c007dcc71d372ec2dc15889935b0181
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/go/goat/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
index 7dfc18719103..77c1e61605f3 100644
--- a/pkgs/by-name/go/goat/package.nix
+++ b/pkgs/by-name/go/goat/package.nix
@@ -1,26 +1,31 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
 }:
+
 buildGoModule {
   pname = "goat";
-  version = "unstable-2022-08-15"; # Upstream currently isn't doing tags/releases.
+  version = "0-unstable-2024-07-31"; # Upstream currently isn't doing tags/releases.
 
   src = fetchFromGitHub {
     owner = "blampe";
     repo = "goat";
-    rev = "07bb911fe3106cc3c1d1097318a9fffe816b59fe";
-    hash = "sha256-gSSDp9Q2hGH85dkE7RoER5ig+Cz1oSOD0FNRBeTZM4U=";
+    rev = "177de93b192b8ffae608e5d9ec421cc99bf68402";
+    hash = "sha256-/DR6RN7dCROp18P7dgm4DMppwdtYl0AOVNMEtXz8ldk=";
   };
 
   vendorHash = "sha256-24YllmSUzRcqWbJ8NLyhsJaoGG2+yE8/eXX6teJ1nV8=";
 
-  meta = with lib; {
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
     description = "Go ASCII Tool. Render ASCII art as SVG diagrams";
     homepage = "https://github.com/blampe/goat";
-    license = licenses.mit;
-    maintainers = with maintainers; [ katexochen ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ katexochen ];
     mainProgram = "goat";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 }
