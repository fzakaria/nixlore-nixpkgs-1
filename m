From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python3Packages.craft-cli: 2.13.0 -> 2.15.0
Date: Tue, 11 Feb 2025 17:30:45 +0000
Message-ID: <381233.patch.5c46fcef9f4a@nixpkgs.nixlore.dev>
In-Reply-To: <381233@nixpkgs.nixlore.dev>
References: <381233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381233/commits/5c46fcef9f4ace72e07635080fa34051fa53d07b
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-cli/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/craft-cli/default.nix b/pkgs/development/python-modules/craft-cli/default.nix
index a11a840cca98..1ab9e9145629 100644
--- a/pkgs/development/python-modules/craft-cli/default.nix
+++ b/pkgs/development/python-modules/craft-cli/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   nix-update-script,
   platformdirs,
+  jinja2,
+  overrides,
   pyyaml,
   setuptools-scm,
   pytest-check,
@@ -13,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "craft-cli";
-  version = "2.13.0";
+  version = "2.15.0";
 
   pyproject = true;
 
@@ -21,7 +23,7 @@ buildPythonPackage rec {
     owner = "canonical";
     repo = "craft-cli";
     tag = version;
-    hash = "sha256-IqK+eU2z63yDMJrHAhETHWoTz5lWK1er9bwYH9Oml18=";
+    hash = "sha256-L8hOQJhjVAMo/WxEHHEk2QorlSdDFMGdcL/Q3Pv6mT4=";
   };
 
   postPatch = ''
@@ -32,6 +34,8 @@ buildPythonPackage rec {
   build-system = [ setuptools-scm ];
 
   dependencies = [
+    jinja2
+    overrides
     platformdirs
     pyyaml
   ];
