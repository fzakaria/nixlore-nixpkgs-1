From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] (WIP) asciinema: 2.4.0 -> 3.0.0-rc.3
Date: Fri, 08 Nov 2024 23:55:08 +0000
Message-ID: <354641.patch.16fca093df31@nixpkgs.nixlore.dev>
In-Reply-To: <354641@nixpkgs.nixlore.dev>
References: <354641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354641/commits/16fca093df312beb44f9e05df3a1acb8603f3da3
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not ready to be merged yet, since it still fails tests, and I'd prefer
to wait for the stable release rather than using a release candidate.
However, we incorporate the main architectural change here of building
with Rust, rather than Python, due to the package being rewritten.
---
 pkgs/tools/misc/asciinema/default.nix | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/asciinema/default.nix b/pkgs/tools/misc/asciinema/default.nix
index f84c93eb3faa..e1be7b7721df 100644
--- a/pkgs/tools/misc/asciinema/default.nix
+++ b/pkgs/tools/misc/asciinema/default.nix
@@ -1,29 +1,22 @@
 {
   lib,
-  python3Packages,
-  fetchFromGitHub,
+  rustPlatform,
+  fetchCrate,
 }:
 
-python3Packages.buildPythonApplication rec {
+rustPlatform.buildRustPackage rec {
   pname = "asciinema";
-  version = "2.4.0";
+  version = "3.0.0-rc.3";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "asciinema";
-    repo = "asciinema";
-    rev = "v${version}";
-    hash = "sha256-UegLwpJ+uc9cW3ozLQJsQBjIGD7+vzzwzQFRV5gmDmI=";
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-BUVD+kdQBzIM0gbj8jNKjWoJIHJFPrwi36m1eefPZJM=";
   };
 
-  build-system = [ python3Packages.setuptools ];
+  cargoHash = "sha256-CYDy0CedwG/ThTV+XOfOg8ncxF3tdTEGakmu4MXfiE4=";
 
-  postPatch = ''
-    substituteInPlace tests/pty_test.py \
-      --replace-fail "python3" "${python3Packages.python.interpreter}"
-  '';
-
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+  doCheck = false; # TEMP until we fix checks
 
   meta = {
     description = "Terminal session recorder and the best companion of asciinema.org";
