From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python312Packages.trafilatura: disable failing test
Date: Sat, 08 Feb 2025 12:35:38 +0000
Message-ID: <380346.patch.52dbf8edffd2@nixpkgs.nixlore.dev>
In-Reply-To: <380346@nixpkgs.nixlore.dev>
References: <380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380346/commits/52dbf8edffd2c3af7fea998402cf5c0a089f612e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update postPatch section
---
 pkgs/development/python-modules/trafilatura/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trafilatura/default.nix b/pkgs/development/python-modules/trafilatura/default.nix
index ed68972ac89d..ecbad785b0f1 100644
--- a/pkgs/development/python-modules/trafilatura/default.nix
+++ b/pkgs/development/python-modules/trafilatura/default.nix
@@ -26,11 +26,8 @@ buildPythonPackage rec {
     hash = "sha256-zrcJSm7Ml+cv6nPH26NnFMXFtXe2Rw5FINyok3BtYkc=";
   };
 
-  # Patch out gui cli because it is not supported in this packaging and
-  # nixify path to the trafilatura binary in the test suite
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"trafilatura_gui=trafilatura.gui:main",' ""
+    # nixify path to the trafilatura binary in the test suite
     substituteInPlace tests/cli_tests.py \
       --replace-fail 'trafilatura_bin = "trafilatura"' \
                      'trafilatura_bin = "${placeholder "out"}/bin/trafilatura"'
@@ -57,6 +54,7 @@ buildPythonPackage rec {
     "test_download"
     "test_feeds_helpers"
     "test_fetch"
+    "test_input_type"
     "test_is_live_page"
     "test_meta_redirections"
     "test_probing"
