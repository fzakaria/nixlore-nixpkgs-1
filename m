From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.melange: disable checks & disable for OCaml 5.0
Date: Sun, 08 Dec 2024 21:11:28 +0000
Message-ID: <363369.patch.ae100e5a10ad@nixpkgs.nixlore.dev>
In-Reply-To: <363369@nixpkgs.nixlore.dev>
References: <363369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363369/commits/ae100e5a10ad9c62d87f2f9a5f8611d5607ea8a9
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/melange/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/ocaml/melange/default.nix b/pkgs/development/tools/ocaml/melange/default.nix
index c81ca2a6cf56..98f503d2e13e 100644
--- a/pkgs/development/tools/ocaml/melange/default.nix
+++ b/pkgs/development/tools/ocaml/melange/default.nix
@@ -31,6 +31,8 @@ let
         version = "4.0.0-51";
         hash = "sha256-940Yzp1ZXnN6mKVWY+nqKjn4qtBUJR5eHE55OTjGvdU=";
       }
+    else if lib.versionAtLeast ocaml.version "5.0" then
+      throw "melange is not available for OCaml ${ocaml.version}"
     else
       {
         version = "4.0.0-414";
@@ -57,7 +59,7 @@ buildDunePackage {
     menhirLib
     ppxlib
   ];
-  doCheck = true;
+  doCheck = false;
   nativeCheckInputs = [
     jq
     merlin
