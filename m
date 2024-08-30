From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fierce: 1.5.0 -> 1.6.0
Date: Fri, 30 Aug 2024 09:32:31 +0000
Message-ID: <338363.patch.0df4023f6942@nixpkgs.nixlore.dev>
In-Reply-To: <338363@nixpkgs.nixlore.dev>
References: <338363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338363/commits/0df4023f6942f3c62fec64a699b9ba9fe6acb443
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mschwager/fierce/compare/refs/tags/1.5.0...1.6.0

Changelog: https://github.com/mschwager/fierce/blob/1.6.0/CHANGELOG.md
---
 pkgs/tools/security/fierce/default.nix | 37 ++++++++++++--------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/tools/security/fierce/default.nix b/pkgs/tools/security/fierce/default.nix
index 07ab18e36a66..b4e3870c7e9f 100644
--- a/pkgs/tools/security/fierce/default.nix
+++ b/pkgs/tools/security/fierce/default.nix
@@ -1,41 +1,38 @@
-{ lib
-, fetchFromGitHub
-, python3
+{
+  lib,
+  fetchFromGitHub,
+  python3,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "fierce";
-  version = "1.5.0";
-  format = "setuptools";
+  version = "1.6.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mschwager";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-9VTPD5i203BTl2nADjq131W9elgnaHNIWGIUuCiYlHg=";
+    repo = "fierce";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-y5ZSDJCTqslU78kXGyk6DajBpX7xz1CVmbhYerHmyis=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    dnspython
-  ];
+  pythonRelaxDeps = [ "dnspython" ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace 'dnspython==1.16.0' 'dnspython'
-  '';
+  build-system = with python3.pkgs; [ poetry-core ];
 
-  # tests require network access
+  dependencies = with python3.pkgs; [ dnspython ];
+
+  # Tests require network access
   doCheck = false;
 
-  pythonImportsCheck = [
-    "fierce"
-  ];
+  pythonImportsCheck = [ "fierce" ];
 
   meta = with lib; {
     description = "DNS reconnaissance tool for locating non-contiguous IP space";
-    mainProgram = "fierce";
     homepage = "https://github.com/mschwager/fierce";
+    changelog = "https://github.com/mschwager/fierce/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ c0bw3b ];
+    mainProgram = "fierce";
   };
 }
