From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] octodns-providers.bind: 0.0.7 -> 1.0.1
Date: Mon, 05 May 2025 19:26:32 +0000
Message-ID: <404452.patch.032053ce70e1@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/032053ce70e15af4eab06650582f61ba8b8b87a0
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-bind/compare/v0.0.7...v1.0.1

Changelog: https://github.com/octodns/octodns-bind/blob/v1.0.1/CHANGELOG.md
---
 pkgs/by-name/oc/octodns/providers/bind/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/bind/package.nix b/pkgs/by-name/oc/octodns/providers/bind/package.nix
index 6f79bbc48a75..8354be694115 100644
--- a/pkgs/by-name/oc/octodns/providers/bind/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/bind/package.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "octodns-bind";
-  version = "0.0.7";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -19,15 +19,15 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-bind";
-    rev = "v${version}";
-    hash = "sha256-cJbmGh0YNIu9fYH4It5SZG39ZsFoiOBERQXRd7kz8FY=";
+    tag = "v${version}";
+    hash = "sha256-ezLaNeqJoi3fcfwQFkiEyYUSlw7cTCikmv0qmPTzrvI=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     octodns
     dnspython
   ];
@@ -43,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "RFC compliant (Bind9) provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-bind";
-    changelog = "https://github.com/octodns/octodns-bind/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/octodns/octodns-bind/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = lib.teams.octodns.members;
+    teams = [ lib.teams.octodns ];
   };
 }
