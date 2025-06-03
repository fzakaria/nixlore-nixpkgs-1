From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.xenstore: modernized derivation - Removed `with lib;` - Added changelog and longDescription
Date: Tue, 03 Jun 2025 23:19:01 +0000
Message-ID: <413745.patch.1bc0858a96cb@nixpkgs.nixlore.dev>
In-Reply-To: <413745@nixpkgs.nixlore.dev>
References: <413745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413745/commits/1bc0858a96cbb2d946f9af672216c126da12bec6
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/xenstore/default.nix        | 23 +++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/xenstore/default.nix b/pkgs/development/ocaml-modules/xenstore/default.nix
index b680e6a081d5..0a76f41f7657 100644
--- a/pkgs/development/ocaml-modules/xenstore/default.nix
+++ b/pkgs/development/ocaml-modules/xenstore/default.nix
@@ -22,11 +22,26 @@ buildDunePackage rec {
   doCheck = true;
   checkInputs = [ ounit2 ];
 
-  meta = with lib; {
+  meta = {
     description = "Xenstore protocol in pure OCaml";
-    license = licenses.lgpl21Only;
-    maintainers = [ maintainers.sternenseemann ];
-    teams = [ teams.xen ];
+    longDescription = ''
+      This repo contains:
+
+        1. a xenstore client library, a merge of the Mirage and XCP ones
+
+        2. a xenstore server library
+
+        3. a xenstore server instance which runs under Unix with libxc
+
+        4. a xenstore server instance which runs on mirage.
+
+
+        The client and the server libraries have sets of unit-tests.
+    '';
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ sternenseemann ];
+    teams = [ lib.teams.xen ];
     homepage = "https://github.com/mirage/ocaml-xenstore";
+    changelog = "https://github.com/mirage/ocaml-xenstore/releases/tag/${version}";
   };
 }
