From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] octodns-providers.gandi: 0.0.3 -> 1.0.0
Date: Mon, 05 May 2025 19:26:34 +0000
Message-ID: <404452.patch.c2720d7d2496@nixpkgs.nixlore.dev>
In-Reply-To: <404452@nixpkgs.nixlore.dev>
References: <404452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404452/commits/c2720d7d24964e1fa4a84ff8ab5dc33be067cdca
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/octodns/octodns-gandi/compare/refs/tags/v0.0.3...refs/tags/v1.0.0

Changelog: https://github.com/octodns/octodns-gandi/blob/refs/tags/v1.0.0/CHANGELOG.md
---
 .../oc/octodns/providers/gandi/package.nix    | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/oc/octodns/providers/gandi/package.nix b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
index fd9959efec7d..a9e434bda87a 100644
--- a/pkgs/by-name/oc/octodns/providers/gandi/package.nix
+++ b/pkgs/by-name/oc/octodns/providers/gandi/package.nix
@@ -12,23 +12,23 @@
 
 buildPythonPackage rec {
   pname = "octodns-gandi";
-  version = "0.0.3";
+  version = "1.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns-gandi";
     tag = "v${version}";
-    hash = "sha256-L7kDkqTVmU8OqjMS3GkML1xBxEuwb9iyYi/YZBB4NSU=";
+    hash = "sha256-+0djfrlKAb9Rv6eaybGAg5YpS5PK3EHFbG/3bxa6WhQ=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     octodns
     requests
   ];
@@ -40,11 +40,12 @@ buildPythonPackage rec {
     requests-mock
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Gandi v5 API provider for octoDNS";
     homepage = "https://github.com/octodns/octodns-gandi";
-    changelog = "https://github.com/octodns/octodns-gandi/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.octodns.members ++ [ maintainers.onny ];
+    changelog = "https://github.com/octodns/octodns-gandi/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.onny ];
+    teams = [ lib.teams.octodns ];
   };
 }
