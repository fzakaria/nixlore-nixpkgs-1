From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] djhtml: refactor
Date: Wed, 23 Oct 2024 05:46:53 +0000
Message-ID: <350641.patch.f3305a504237@nixpkgs.nixlore.dev>
In-Reply-To: <350641@nixpkgs.nixlore.dev>
References: <350641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350641/commits/f3305a504237f6e777261ad778840c579f673fe7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/djhtml/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/djhtml/default.nix b/pkgs/development/tools/djhtml/default.nix
index 1c5895466555..1859249eb0f3 100644
--- a/pkgs/development/tools/djhtml/default.nix
+++ b/pkgs/development/tools/djhtml/default.nix
@@ -1,28 +1,30 @@
 { lib
 , buildPythonApplication
 , fetchFromGitHub
-, pythonOlder
+, setuptools
 }:
 buildPythonApplication rec {
   pname = "djhtml";
   version = "3.0.7";
-
-  format = "setuptools";
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rtts";
-    repo = pname;
+    repo = "djhtml";
     rev = "refs/tags/${version}";
     hash = "sha256-W93J3UFUrCqT718zoGcu96ORYFt0NLyYP7iVWbr8FYo=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "djhtml" ];
 
   meta = with lib; {
     homepage = "https://github.com/rtts/djhtml";
     description = "Django/Jinja template indenter";
+    changelog = "https://github.com/rtts/djhtml/releases/tag/${version}";
     license = licenses.gpl3Plus;
     maintainers = [ ];
+    mainProgram = "djhtml";
   };
 }
