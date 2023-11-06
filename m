From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.pyml:_20220905_=E2=86=92_20231101?=
Date: Mon, 06 Nov 2023 23:08:28 +0000
Message-ID: <265954.patch.7966c0d42bb3@nixpkgs.nixlore.dev>
In-Reply-To: <265954@nixpkgs.nixlore.dev>
References: <265954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265954/commits/7966c0d42bb388babda5d3c54194618921af1307
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thierry-martinez/pyml/releases/tag/20231101
Diff: https://github.com/thierry-martinez/pyml/compare/20220905...20231101
---
 .../ocaml-modules/pyml/default.nix            | 23 ++++---------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/ocaml-modules/pyml/default.nix b/pkgs/development/ocaml-modules/pyml/default.nix
index 8358be50032a..ed7f2ef559ed 100644
--- a/pkgs/development/ocaml-modules/pyml/default.nix
+++ b/pkgs/development/ocaml-modules/pyml/default.nix
@@ -9,31 +9,15 @@
 
 buildDunePackage rec {
   pname = "pyml";
-  version = "20220905";
+  version = "20231101";
 
   src = fetchFromGitHub {
     owner = "thierry-martinez";
     repo = "pyml";
     rev = version;
-    sha256 = "PL4tFIKQLRutSn9Sf84/ImJv0DqkstNnJaNBqWDTKDQ=";
+    sha256 = "sha256-0Yy5T/S3Npwt0XJmEsdXGg5AXYi9vV9UG9nMSzz/CEc=";
   };
 
-  patches = [
-    # Fixes test crash.
-    # https://github.com/thierry-martinez/pyml/issues/85
-    (fetchpatch {
-      url = "https://github.com/thierry-martinez/pyml/commit/a0bc5aca8632bea273f869d622cad2f55e754a7c.patch";
-      sha256 = "bOqAokm5DE5rlvkBMQZtwMppRmoK9cvjJeGeP6BusnE=";
-      excludes = [
-        "CHANGES.md"
-      ];
-    })
-    (fetchpatch {
-      url = "https://github.com/thierry-martinez/pyml/commit/97407473800b3f6215190643c1e6b9bd25d5caeb.patch";
-      hash = "sha256-7CrVuV4JT7fyi/ktWz4nNOG/BbqsQVCoJwCAhE2y4YU=";
-    })
-  ];
-
   buildInputs = [
     utop
   ];
@@ -44,7 +28,8 @@ buildDunePackage rec {
   ];
 
   nativeCheckInputs = [
-    python3.pkgs.numpy python3.pkgs.ipython
+    python3.pkgs.numpy
+    python3.pkgs.ipython
   ];
 
   strictDeps = true;
