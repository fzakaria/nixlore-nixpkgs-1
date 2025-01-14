From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bitv: 1.3 -> 2.0 Changelog: https://github.com/backtracking/bitv/releases/tag/2.0 Diff: https://github.com/backtracking/bitv/compare/1.3...2.0
Date: Tue, 14 Jan 2025 06:27:09 +0000
Message-ID: <373646.patch.3deb35cd0e08@nixpkgs.nixlore.dev>
In-Reply-To: <373646@nixpkgs.nixlore.dev>
References: <373646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373646/commits/3deb35cd0e0892066b0c6a6b0e80f190c9f9b891
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/bitv/default.nix            | 54 +++++++------------
 1 file changed, 19 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitv/default.nix b/pkgs/development/ocaml-modules/bitv/default.nix
index 6b9325dc0c52..fa8444261740 100644
--- a/pkgs/development/ocaml-modules/bitv/default.nix
+++ b/pkgs/development/ocaml-modules/bitv/default.nix
@@ -1,42 +1,26 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
-  autoreconfHook,
-  which,
-  ocaml,
-  findlib,
+  buildDunePackage,
 }:
 
-if lib.versionOlder ocaml.version "4.02" then
-  throw "bitv is not available for OCaml ${ocaml.version}"
-else
+buildDunePackage rec {
+  pname = "bitv";
+  version = "2.0";
+  minimalOCamlVersion = "4.08";
 
-  stdenv.mkDerivation rec {
-    pname = "ocaml${ocaml.version}-bitv";
-    version = "1.3";
+  src = fetchFromGitHub {
+    owner = "backtracking";
+    repo = "bitv";
+    tag = version;
+    hash = "sha256-llfbdrvxrz6323G2LBAtKaXOrHQriFzaz3ulvFVhH6s=";
+  };
 
-    src = fetchFromGitHub {
-      owner = "backtracking";
-      repo = "bitv";
-      rev = version;
-      sha256 = "sha256-sZwq6c10hBBS9tGvKlWD9GE3JBrZPByfDrXE6xIPcG4=";
-    };
-
-    nativeBuildInputs = [
-      autoreconfHook
-      which
-      ocaml
-      findlib
-    ];
-
-    createFindlibDestdir = true;
-
-    meta = {
-      description = "Bit vector library for OCaml";
-      license = lib.licenses.lgpl21;
-      homepage = "https://github.com/backtracking/bitv";
-      maintainers = [ lib.maintainers.vbgl ];
-      inherit (ocaml.meta) platforms;
-    };
-  }
+  meta = {
+    description = "Bit vector library for OCaml";
+    license = lib.licenses.lgpl21;
+    homepage = "https://github.com/backtracking/bitv";
+    changelog = "https://github.com/backtracking/bitv/releases/tag/${version}";
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
