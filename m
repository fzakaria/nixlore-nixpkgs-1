From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skeema:1.12.0 -> 1.12.1
Date: Tue, 03 Dec 2024 00:54:20 +0000
Message-ID: <361282.patch.805fbcb12df6@nixpkgs.nixlore.dev>
In-Reply-To: <361282@nixpkgs.nixlore.dev>
References: <361282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361282/commits/805fbcb12df6f59317208392ac6b970456829a88
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skeema/package.nix | 32 ++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sk/skeema/package.nix b/pkgs/by-name/sk/skeema/package.nix
index a89538b2966b..ba4ea7ba6088 100644
--- a/pkgs/by-name/sk/skeema/package.nix
+++ b/pkgs/by-name/sk/skeema/package.nix
@@ -1,33 +1,43 @@
-{ lib, buildGoModule, fetchFromGitHub, coreutils, testers, skeema }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  coreutils,
+  testers,
+  skeema,
+}:
 
 buildGoModule rec {
   pname = "skeema";
-  version = "1.12.0";
+  version = "1.12.1";
 
   src = fetchFromGitHub {
     owner = "skeema";
     repo = "skeema";
     rev = "v${version}";
-    hash = "sha256-MdaMK65PWreIPTuhsm+2ZVRQ8t/wYijkENk8qvX9oEM=";
+    hash = "sha256-XA4Bi11XstL9tqQqv7t4toQN464n1CePM51VmaUIRaE=";
   };
 
   vendorHash = null;
 
   CGO_ENABLED = 0;
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [
+    "-s"
+    "-w"
+  ];
 
   preCheck = ''
     # Fix tests expecting /usr/bin/printf and /bin/echo
     substituteInPlace skeema_cmd_test.go \
-      --replace /usr/bin/printf "${coreutils}/bin/printf"
+      --replace-fail /usr/bin/printf "${coreutils}/bin/printf"
 
     substituteInPlace internal/fs/dir_test.go \
-      --replace /bin/echo "${coreutils}/bin/echo" \
-      --replace /usr/bin/printf "${coreutils}/bin/printf"
+      --replace-fail /bin/echo "${coreutils}/bin/echo" \
+      --replace-fail /usr/bin/printf "${coreutils}/bin/printf"
 
     substituteInPlace internal/applier/ddlstatement_test.go \
-      --replace /bin/echo "${coreutils}/bin/echo"
+      --replace-fail /bin/echo "${coreutils}/bin/echo"
   '';
 
   checkFlags =
@@ -51,11 +61,11 @@ buildGoModule rec {
     package = skeema;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Declarative pure-SQL schema management for MySQL and MariaDB";
     homepage = "https://skeema.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ aaronjheng ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aaronjheng ];
     mainProgram = "skeema";
   };
 }
