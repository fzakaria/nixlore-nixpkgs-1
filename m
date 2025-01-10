From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ocamlPackages.camlp4: fix build
Date: Fri, 10 Jan 2025 22:02:21 +0000
Message-ID: <372762.patch.c9486e982820@nixpkgs.nixlore.dev>
In-Reply-To: <372762@nixpkgs.nixlore.dev>
References: <372762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372762/commits/c9486e982820c9028015148697d3120954e3a13a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/camlp4/default.nix            | 35 ++++++++++++++++---
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp4/default.nix b/pkgs/development/tools/ocaml/camlp4/default.nix
index ac76bfba3f32..89cdc1eb6ec3 100644
--- a/pkgs/development/tools/ocaml/camlp4/default.nix
+++ b/pkgs/development/tools/ocaml/camlp4/default.nix
@@ -4,10 +4,12 @@
   fetchzip,
   which,
   ocaml,
+  camlp-streams,
   ocamlbuild,
+  findlib,
 }:
 
-if lib.versionAtLeast ocaml.version "4.15" then
+if lib.versionAtLeast ocaml.version "5.4" then
   throw "camlp4 is not available for OCaml ${ocaml.version}"
 else
 
@@ -66,6 +68,22 @@ else
           version = "4.14+1";
           sha256 = "sha256-cPN3GioZT/Zt6uzbjGUPEGVJcPQdsAnCkU/AQoPfvuo=";
         };
+        "5.0" = {
+          version = "5.0";
+          sha256 = "sha256-oZptFNPUEAq5YlcqAoDWfLghGMF9AN7E7hUN55SAX+4=";
+        };
+        "5.1" = {
+          version = "5.1";
+          sha256 = "sha256-Ubedjg3BeHA0bJbEalQN9eEk5+LRAI/er+8mWfVYchg=";
+        };
+        "5.2" = {
+          version = "5.2";
+          sha256 = "sha256-lzbc9xsgeYlbVf71O+PWYS14QivAH1aPdnvWhe0HHME=";
+        };
+        "5.3" = {
+          version = "5.3";
+          sha256 = "sha256-V/kKhTP9U4jWDFuQKuB7BS3XICg1lq/2Avj7UJR55+k=";
+        };
       }
       .${ocaml.meta.branch};
   in
@@ -81,9 +99,18 @@ else
 
     strictDeps = true;
 
-    nativeBuildInputs = [
-      which
-      ocaml
+    nativeBuildInputs =
+      [
+        which
+        ocaml
+        ocamlbuild
+      ]
+      ++ lib.optionals (lib.versionAtLeast ocaml.version "5.0") [
+        findlib
+      ];
+
+    buildInputs = lib.optionals (lib.versionAtLeast ocaml.version "5.0") [
+      camlp-streams
       ocamlbuild
     ];
 
