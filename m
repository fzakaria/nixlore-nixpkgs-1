From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.torchmetrics: 1.4.1 -> 1.4.2
Date: Fri, 13 Sep 2024 20:05:45 +0000
Message-ID: <341657.patch.7123d83118ac@nixpkgs.nixlore.dev>
In-Reply-To: <341657@nixpkgs.nixlore.dev>
References: <341657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341657/commits/7123d83118acdd046afa31a6c5e7d3fcd6c5e349
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Lightning-AI/torchmetrics/compare/refs/tags/v1.4.1...v1.4.2

Changelog: https://github.com/Lightning-AI/torchmetrics/releases/tag/v1.4.2
---
 pkgs/development/python-modules/torchmetrics/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchmetrics/default.nix b/pkgs/development/python-modules/torchmetrics/default.nix
index a98c7178fe71..cf08a09e552a 100644
--- a/pkgs/development/python-modules/torchmetrics/default.nix
+++ b/pkgs/development/python-modules/torchmetrics/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # dependencies
@@ -29,19 +28,17 @@
 
 let
   pname = "torchmetrics";
-  version = "1.4.1";
+  version = "1.4.2";
 in
 buildPythonPackage {
   inherit pname version;
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "Lightning-AI";
     repo = "torchmetrics";
     rev = "refs/tags/v${version}";
-    hash = "sha256-NOxj1vVY9ynCS/Pf6V+ONNx50jjKqfkhzYbc60Sf4Qw=";
+    hash = "sha256-YieIz99QFnuW3hTtNFgxhkNnSXGsTG2qqYhRCyvZo7Q=";
   };
 
   dependencies = [
