From: "Carles Rafols" <41967813+karb94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trafilatura: fix build
Date: Sun, 09 Feb 2025 13:34:44 +0000
Message-ID: <380632.patch.950ef871d0b2@nixpkgs.nixlore.dev>
In-Reply-To: <380632@nixpkgs.nixlore.dev>
References: <380632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380632/commits/950ef871d0b2ab3a6bc15e39f0bce2812560a49d
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trafilatura/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index ed68972ac89d..c57b6ab10ac4 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -29,8 +29,6 @@ buildPythonPackage rec {
   # Patch out gui cli because it is not supported in this packaging and
   # nixify path to the trafilatura binary in the test suite
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"trafilatura_gui=trafilatura.gui:main",' ""
     substituteInPlace tests/cli_tests.py \
       --replace-fail 'trafilatura_bin = "trafilatura"' \
                      'trafilatura_bin = "${placeholder "out"}/bin/trafilatura"'
@@ -63,6 +61,8 @@ buildPythonPackage rec {
     "test_queue"
     "test_redirection"
     "test_whole"
+    # Requires docs which Pypi source code does not provide
+    "test_input_type"
   ];
 
   pythonImportsCheck = [ "trafilatura" ];
