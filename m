From: "Norbert Melzer" <timmelzer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] exercism: 3.4.1 -> 3.5.0
Date: Thu, 22 Aug 2024 20:13:46 +0000
Message-ID: <336615.patch.1933c866a522@nixpkgs.nixlore.dev>
In-Reply-To: <336615@nixpkgs.nixlore.dev>
References: <336615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336615/commits/1933c866a522b1ecfca2ffdd65a88cc14551ffa3
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exercism/package.nix | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ex/exercism/package.nix b/pkgs/by-name/ex/exercism/package.nix
index bcd611573aed..62c077937e84 100644
--- a/pkgs/by-name/ex/exercism/package.nix
+++ b/pkgs/by-name/ex/exercism/package.nix
@@ -1,14 +1,19 @@
-{ lib, buildGoModule, fetchFromGitHub, nix-update-script }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
 
 buildGoModule rec {
   pname = "exercism";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "exercism";
-    repo  = "cli";
-    rev   = "refs/tags/v${version}";
-    hash  = "sha256-ohqfwK0RWSY7/GsUa/VTAD5pcuzQIkx8z3n5rKEb7hY=";
+    repo = "cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-59amolizTeQ7fpgWuE6NM8//ou9JKGfFsLustzXrWN0=";
   };
 
   vendorHash = "sha256-xY3C3emqtPIKyxIN9aEkrLXhTxWNmo0EJXNZVtbtIvs=";
@@ -20,10 +25,13 @@ buildGoModule rec {
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
-   inherit (src.meta) homepage;
-   description = "Go based command line tool for exercism.io";
-   license     = licenses.mit;
-   maintainers = [ maintainers.rbasso maintainers.nobbz ];
-   mainProgram = "exercism";
+    inherit (src.meta) homepage;
+    description = "Go based command line tool for exercism.io";
+    license = licenses.mit;
+    maintainers = [
+      maintainers.rbasso
+      maintainers.nobbz
+    ];
+    mainProgram = "exercism";
   };
 }
