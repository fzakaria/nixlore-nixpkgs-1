From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.jupyter-events: 0.11.0 -> 0.12.0
Date: Sat, 15 Feb 2025 01:09:07 +0000
Message-ID: <382180.patch.2bc7dee2685a@nixpkgs.nixlore.dev>
In-Reply-To: <382180@nixpkgs.nixlore.dev>
References: <382180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382180/commits/2bc7dee2685a81759572e2023fafb3672dedea83
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter/jupyter_events/compare/refs/tags/v0.11.0...v0.12.0

Changelog: https://github.com/jupyter/jupyter_events/releases/tag/v0.12.0
---
 .../python-modules/jupyter-events/default.nix   | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-events/default.nix b/pkgs/development/python-modules/jupyter-events/default.nix
index 439de0c2224a..22f5655f9517 100644
--- a/pkgs/development/python-modules/jupyter-events/default.nix
+++ b/pkgs/development/python-modules/jupyter-events/default.nix
@@ -2,14 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  pythonOlder,
 
   # build
   hatchling,
 
   # runtime
   jsonschema,
+  packaging,
   python-json-logger,
   pyyaml,
   referencing,
@@ -29,29 +28,21 @@
 
 buildPythonPackage rec {
   pname = "jupyter-events";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter";
     repo = "jupyter_events";
     tag = "v${version}";
-    hash = "sha256-e+BxJc/i5lpljvv6Uwqwrog+nLJ4NOBSqd47Q7DELOE=";
+    hash = "sha256-l/u0XRP6mjqXywVzRXTWSm4E5a6o2oCdOBGGzLb85Ek=";
   };
 
-  patches = [
-    # https://github.com/jupyter/jupyter_events/pull/110
-    (fetchpatch2 {
-      name = "python-json-logger-compatibility.patch";
-      url = "https://github.com/jupyter/jupyter_events/commit/6704ea630522f44542d83608f750da0068e41443.patch";
-      hash = "sha256-PfmOlbXRFdQxhM3SngjjUNsiueuUfCO7xlyLDGSnzj4=";
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
     jsonschema
+    packaging
     python-json-logger
     pyyaml
     referencing
