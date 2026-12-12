From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanist: patch php and sh shebangs
Date: Sat, 12 Dec 2026 12:31:39 +0000
Message-ID: <601317.patch.08eb9ea03d2b@nixpkgs.nixlore.dev>
In-Reply-To: <601317@nixpkgs.nixlore.dev>
References: <601317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601317/commits/08eb9ea03d2b19fd673d1fd8032e52819058cc67
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcanist/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arcanist/package.nix b/pkgs/by-name/ar/arcanist/package.nix
index d3bd78363c3b..3e023f036d54 100644
--- a/pkgs/by-name/ar/arcanist/package.nix
+++ b/pkgs/by-name/ar/arcanist/package.nix
@@ -9,6 +9,7 @@
   installShellFiles,
   which,
   python3,
+  bashNonInteractive,
 }:
 
 # Make a custom wrapper. If `wrapProgram` is used, arcanist thinks .arc-wrapped is being
@@ -48,7 +49,11 @@ stdenv.mkDerivation {
 
   # python3 stays in buildInputs so patchShebangs resolves the
   # arcanoid.py shebang; php also runs at build time (xhpast codegen).
-  buildInputs = [ python3 ];
+  buildInputs = [
+    python3
+    php
+    bashNonInteractive
+  ];
 
   nativeBuildInputs = [
     bison
