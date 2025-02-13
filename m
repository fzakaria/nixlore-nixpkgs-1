From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pip-audit: 2.7.3 -> 2.8.0
Date: Thu, 13 Feb 2025 22:17:56 +0000
Message-ID: <381879.patch.16a84fa3298a@nixpkgs.nixlore.dev>
In-Reply-To: <381879@nixpkgs.nixlore.dev>
References: <381879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381879/commits/16a84fa3298ad380ac9ecaf19c75a93a635f68be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trailofbits/pip-audit/compare/refs/tags/v2.7.3...v2.8.0

Changelog: https://github.com/pypa/pip-audit/releases/tag/v2.8.0
---
 pkgs/by-name/pi/pip-audit/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pip-audit/package.nix b/pkgs/by-name/pi/pip-audit/package.nix
index 6522775d1e4e..10a402a621a9 100644
--- a/pkgs/by-name/pi/pip-audit/package.nix
+++ b/pkgs/by-name/pi/pip-audit/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "pip-audit";
-  version = "2.7.3";
-  pyproject = true;
+  version = "2.8.0";
+  format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "trailofbits";
     repo = "pip-audit";
     tag = "v${version}";
-    hash = "sha256-MRFfF5OygUCIdUnPvxhYk4IcLSWGgmlw2qgzPoZDniw=";
+    hash = "sha256-UW7pJYMcc8Myc4DmrZqAPUhAVs9J6o8/6QQb5vxskcg=";
   };
 
   build-system = with python3.pkgs; [ flit-core ];
@@ -27,6 +27,7 @@ python3.pkgs.buildPythonApplication rec {
       packaging
       pip-api
       pip-requirements-parser
+      platformdirs
       rich
       toml
     ]
@@ -62,7 +63,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Tool for scanning Python environments for known vulnerabilities";
     homepage = "https://github.com/trailofbits/pip-audit";
     changelog = "https://github.com/pypa/pip-audit/releases/tag/v${version}";
-    license = with licenses; [ asl20 ];
+    license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
     mainProgram = "pip-audit";
   };
