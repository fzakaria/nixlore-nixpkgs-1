From: "brokenpip3" <brokenpip3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tuir: 1.29.0 -> 1.31.0
Date: Fri, 30 Aug 2024 08:00:01 +0000
Message-ID: <338353.patch.5a60378393d7@nixpkgs.nixlore.dev>
In-Reply-To: <338353@nixpkgs.nixlore.dev>
References: <338353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338353/commits/5a60378393d76d640b6865493408993c145df351
X-GitHub-Login: brokenpip3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tuir/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/tuir/default.nix b/pkgs/applications/misc/tuir/default.nix
index a1c4f60c4e65..80e7682df340 100644
--- a/pkgs/applications/misc/tuir/default.nix
+++ b/pkgs/applications/misc/tuir/default.nix
@@ -3,13 +3,13 @@
 with python3Packages;
 buildPythonApplication rec {
   pname = "tuir";
-  version = "1.29.0";
+  version = "1.31.0";
 
   src = fetchFromGitLab {
-    owner = "ajak";
+    owner = "Chocimier";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1fqp6bvq8kzdsf3nna4mn1phdcixpx76bya43xrivxjbzsfl59ib";
+    hash = "sha256-VYBtD3Ex6+iIRNvX6jF0b0iPvno41/58xCRydiyssvk=";
   };
 
   # Tests try to access network
@@ -21,12 +21,12 @@ buildPythonApplication rec {
 
   nativeCheckInputs = [ coverage coveralls docopt mock pylint pytest vcrpy ];
 
-  propagatedBuildInputs = [ beautifulsoup4 decorator kitchen requests six ];
+  propagatedBuildInputs = [ beautifulsoup4 decorator kitchen mailcap-fix requests six ];
 
   meta = with lib; {
     description = "Browse Reddit from your Terminal (fork of rtv)";
     mainProgram = "tuir";
-    homepage = "https://gitlab.com/ajak/tuir/";
+    homepage = "https://gitlab.com/Chocimier/tuir";
     license = licenses.mit;
     maintainers = with maintainers; [ Br1ght0ne matthiasbeyer ];
   };
