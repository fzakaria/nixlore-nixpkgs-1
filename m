From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] kolla: 18.1.0 -> 19.4.0
Date: Wed, 30 Apr 2025 22:40:00 +0000
Message-ID: <403165.patch.f70b1fce32e8@nixpkgs.nixlore.dev>
In-Reply-To: <403165@nixpkgs.nixlore.dev>
References: <403165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403165/commits/f70b1fce32e807d877dc6bc874d76de089308062
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/kolla/compare/18.1.0...19.4.0
---
 pkgs/by-name/ko/kolla/package.nix | 27 ++++++++++++---------------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ko/kolla/package.nix b/pkgs/by-name/ko/kolla/package.nix
index d3a635baef4c..975d44e5bce9 100644
--- a/pkgs/by-name/ko/kolla/package.nix
+++ b/pkgs/by-name/ko/kolla/package.nix
@@ -1,23 +1,19 @@
 {
   lib,
-  python311Packages,
+  python3Packages,
   fetchFromGitHub,
   bashate,
 }:
 
-let
-  pythonPackages = python311Packages;
-in
-pythonPackages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "kolla";
-  version = "18.1.0";
-
+  version = "19.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "kolla";
-    hash = "sha256-jLD6ILihymQlWkkpGYC4OX8BKLpQurAK6Y5Xpju+QAI=";
+    hash = "sha256-yVNMCqg6eAUhLg3iAjDkYpMoIKc6OksDri9jNpyaS7c=";
     rev = version;
   };
 
@@ -26,21 +22,22 @@ pythonPackages.buildPythonApplication rec {
       --replace-fail "os.path.join(sys.prefix, 'share/kolla')," \
       "os.path.join(PROJECT_ROOT, '../../../share/kolla'),"
 
-    substituteInPlace test-requirements.txt \
-      --replace-fail "hacking>=3.0.1,<3.1.0" "hacking"
-
     sed -e 's/git_info = .*/git_info = "${version}"/' -i kolla/version.py
   '';
 
+  pythonRelaxDeps = [
+    "hacking"
+  ];
+
   # fake version to make pbr.packaging happy
   env.PBR_VERSION = version;
 
-  build-system = with pythonPackages; [
+  build-system = with python3Packages; [
     setuptools
     pbr
   ];
 
-  dependencies = with pythonPackages; [
+  dependencies = with python3Packages; [
     docker
     jinja2
     oslo-config
@@ -49,10 +46,10 @@ pythonPackages.buildPythonApplication rec {
   ];
 
   postInstall = ''
-    cp kolla/template/repos.yaml $out/${pythonPackages.python.sitePackages}/kolla/template/
+    cp kolla/template/repos.yaml $out/${python3Packages.python.sitePackages}/kolla/template/
   '';
 
-  nativeCheckInputs = with pythonPackages; [
+  nativeCheckInputs = with python3Packages; [
     testtools
     stestr
     oslotest
