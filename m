From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.language-tool-python: fix definition
Date: Mon, 31 Mar 2025 08:02:49 +0000
Message-ID: <394838.patch.e7c641248e7b@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838/commits/e7c641248e7ba692039a2d0e7534b2b8c873dbd1
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/language-tool-python/default.nix   | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/language-tool-python/default.nix b/pkgs/development/python-modules/language-tool-python/default.nix
index 63d606a0dea1..8ea9d1df2ab1 100644
--- a/pkgs/development/python-modules/language-tool-python/default.nix
+++ b/pkgs/development/python-modules/language-tool-python/default.nix
@@ -1,8 +1,13 @@
 {
-  python3,
   fetchFromGitHub,
   buildPythonPackage,
   lib,
+  setuptools,
+  requests,
+  tqdm,
+  psutil,
+  toml,
+  pip,
 }:
 buildPythonPackage rec {
   pname = "language-tool-python";
@@ -17,8 +22,8 @@ buildPythonPackage rec {
     hash = "sha256-v82RCg2lE0/ETJTiMogrI09fZ28tq1jhzFhbC89kbTU=";
   };
 
-  build-system = [ python3.pkgs.setuptools ];
-  dependencies = with python3.pkgs; [
+  build-system = [ setuptools ];
+  dependencies = [
     requests
     tqdm
     psutil
