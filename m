From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.webdataset: disable tests that hang on Darwin
Date: Wed, 07 May 2025 18:44:52 +0000
Message-ID: <405015.patch.5fe815c93ee1@nixpkgs.nixlore.dev>
In-Reply-To: <405015@nixpkgs.nixlore.dev>
References: <405015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405015/commits/5fe815c93ee1bf0df8e96922c4ded30e68582e51
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests/webdataset/test_loaders.py causes the build to hang at the end of checkPhase on Darwin.
---
 pkgs/development/python-modules/webdataset/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/webdataset/default.nix b/pkgs/development/python-modules/webdataset/default.nix
index 77236a576649..bf7794d33608 100644
--- a/pkgs/development/python-modules/webdataset/default.nix
+++ b/pkgs/development/python-modules/webdataset/default.nix
@@ -93,6 +93,8 @@ buildPythonPackage rec {
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
     # Issue with creating a temp file in the sandbox
     "tests/wids/test_wids_mmtar.py"
+    # hangs the build *after* the tests
+    "tests/webdataset/test_loaders.py"
   ];
 
   meta = {
