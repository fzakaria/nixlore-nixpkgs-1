From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] octodns: 1.10.0 -> 1.11.0
Date: Tue, 29 Apr 2025 19:38:35 +0000
Message-ID: <402887.patch.d39e75bb8b8c@nixpkgs.nixlore.dev>
In-Reply-To: <402887@nixpkgs.nixlore.dev>
References: <402887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402887/commits/d39e75bb8b8c6905ee0752bba627ad96b67ad87d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/octodns/octodns/compare/v1.10.0...v1.11.0
---
 pkgs/tools/networking/octodns/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/networking/octodns/default.nix b/pkgs/tools/networking/octodns/default.nix
index 8593326ddfe2..b823519acaff 100644
--- a/pkgs/tools/networking/octodns/default.nix
+++ b/pkgs/tools/networking/octodns/default.nix
@@ -19,16 +19,16 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "octodns";
-  version = "1.10.0";
+  version = "1.11.0";
   pyproject = true;
 
-  disabled = python.pythonOlder "3.8";
+  disabled = python.pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "octodns";
     repo = "octodns";
     tag = "v${version}";
-    hash = "sha256-L3c4lYt/fgMctJFArc1XlR+hvpz10kcBcYYXajnNQr0=";
+    hash = "sha256-zCEfg6AAyclDBzSVQiGrE8Ol/9C7STq0VChepBt73GQ=";
   };
 
   build-system = with python3Packages; [
@@ -69,11 +69,11 @@ python3Packages.buildPythonApplication rec {
       '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Tools for managing DNS across multiple providers";
     homepage = "https://github.com/octodns/octodns";
     changelog = "https://github.com/octodns/octodns/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = teams.octodns.members;
+    license = lib.licenses.mit;
+    maintainers = lib.teams.octodns.members;
   };
 }
