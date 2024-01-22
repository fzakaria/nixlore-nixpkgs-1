From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pythonPackages.oncalendar: use pytestCheckHook
Date: Mon, 22 Jan 2024 14:14:53 +0000
Message-ID: <282912.patch.08746b5cf79c@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912/commits/08746b5cf79cbdd9ca68fff3ed8bdc72f29b7027
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oncalendar/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/oncalendar/default.nix b/pkgs/development/python-modules/oncalendar/default.nix
index 976e663857dd..5b4920a6cef7 100644
--- a/pkgs/development/python-modules/oncalendar/default.nix
+++ b/pkgs/development/python-modules/oncalendar/default.nix
@@ -1,7 +1,7 @@
 { lib
-, python
 , buildPythonPackage
 , fetchFromGitHub
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
@@ -15,9 +15,7 @@ buildPythonPackage rec {
     hash = "sha256-eQYxOnL4/TJbY/nijcPl8TqK2MrwcdISKGfZQoI7828=";
   };
 
-  checkPhase = ''
-    ${python.interpreter} setup.py test
-  '';
+  nativeBuildInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "oncalendar" ];
 
