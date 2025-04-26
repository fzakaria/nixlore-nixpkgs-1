From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.findlib: fix build with bytecode mode
Date: Sat, 26 Apr 2025 18:06:28 +0000
Message-ID: <402087.patch.11fcf324796b@nixpkgs.nixlore.dev>
In-Reply-To: <402087@nixpkgs.nixlore.dev>
References: <402087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402087/commits/11fcf324796b9b78f5e2636f7e3ef3e007e35a38
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/findlib/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index b0d8326fc98d..4d8f48f6f1c7 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -39,10 +39,13 @@ stdenv.mkDerivation rec {
     "${placeholder "out"}/etc/findlib.conf"
   ];
 
-  buildFlags = [
-    "all"
-    "opt"
-  ];
+  buildFlags =
+    [
+      "all"
+    ]
+    ++ lib.optionals ocaml.nativeCompilers [
+      "opt"
+    ];
 
   setupHook = writeText "setupHook.sh" ''
     addOCamlPath () {
