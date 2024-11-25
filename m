From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.radicale-infcloud: modernize
Date: Mon, 25 Nov 2024 14:48:05 +0000
Message-ID: <359019.patch.d1ae6774ca87@nixpkgs.nixlore.dev>
In-Reply-To: <359019@nixpkgs.nixlore.dev>
References: <359019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359019/commits/d1ae6774ca87f07b5e078f2b5f4878cf06d63b45
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 077802d97425a0608a352bdf4a9e5de6ea2bf046)
---
 .../python-modules/radicale-infcloud/default.nix         | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/radicale-infcloud/default.nix b/pkgs/development/python-modules/radicale-infcloud/default.nix
index 778090071856..073d5125859e 100644
--- a/pkgs/development/python-modules/radicale-infcloud/default.nix
+++ b/pkgs/development/python-modules/radicale-infcloud/default.nix
@@ -3,12 +3,13 @@
   fetchFromGitHub,
   buildPythonPackage,
   radicale,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "radicale-infcloud";
   version = "unstable-2022-04-18";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unrud";
@@ -17,7 +18,9 @@ buildPythonPackage {
     hash = "sha256-xzBWIx2OOkCtBjlff1Z0VqgMhxWtgiOKutXUadT3tIo=";
   };
 
-  propagatedBuildInputs = [ radicale ];
+  build-system = [ setuptools ];
+
+  dependencies = [ radicale ];
 
   # has no tests
   doCheck = false;
@@ -29,7 +32,7 @@ buildPythonPackage {
     description = "Integrate InfCloud into Radicale's web interface";
     license = with licenses; [
       agpl3Plus
-      gpl3
+      gpl3Plus
     ];
     maintainers = with maintainers; [ erictapen ];
   };
