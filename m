From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mopidy-local: use fetchPypi again
Date: Sun, 09 Mar 2025 16:51:17 +0000
Message-ID: <388467.patch.aa51851af779@nixpkgs.nixlore.dev>
In-Reply-To: <388467@nixpkgs.nixlore.dev>
References: <388467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388467/commits/aa51851af779484807ee83e2fe61c42916b1c3e6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/local.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/mopidy/local.nix b/pkgs/applications/audio/mopidy/local.nix
index eb9852e4980e..10613e532944 100644
--- a/pkgs/applications/audio/mopidy/local.nix
+++ b/pkgs/applications/audio/mopidy/local.nix
@@ -2,7 +2,7 @@
   lib,
   mopidy,
   python3Packages,
-  fetchurl,
+  fetchPypi,
   fetchpatch,
 }:
 
@@ -10,11 +10,10 @@ python3Packages.buildPythonApplication rec {
   pname = "Mopidy-Local";
   version = "3.3.0";
 
-  # We can't use fetchPypi here because the name of the file does not match the
-  # name of the package.
-  src = fetchurl {
-    url = "https://files.pythonhosted.org/packages/02/c5/d099a05df7d6b0687071aa7d2d7a3499802b3b4b641531cd46ec8e6e7035/mopidy_local-3.3.0.tar.gz";
-    sha256 = "cba6ed6c693952255a9f5efcc7b77d8eae4e4e728c6ee9621efd1a471b992b7a";
+  src = fetchPypi {
+    inherit version;
+    pname = "mopidy_local";
+    hash = "sha256-y6btbGk5UiVan178x7d9jq5OTnKMbuliHv0aRxuZK3o=";
   };
 
   propagatedBuildInputs = [
