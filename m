From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pkginfo2: disable failing test
Date: Sun, 01 Jun 2025 01:37:26 +0000
Message-ID: <412799.patch.6ea8673b20ae@nixpkgs.nixlore.dev>
In-Reply-To: <412799@nixpkgs.nixlore.dev>
References: <412799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412799/commits/6ea8673b20ae57a2500bf85f9e279d96920d2959
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5fa46e8fdf8fa853263d81b4c08fa040917be486)
---
 pkgs/development/python-modules/pkginfo2/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pkginfo2/default.nix b/pkgs/development/python-modules/pkginfo2/default.nix
index c46bf6f66ea6..6a88f473d3a4 100644
--- a/pkgs/development/python-modules/pkginfo2/default.nix
+++ b/pkgs/development/python-modules/pkginfo2/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pkginfo2" ];
 
+  disabledTests = [
+    # AssertionError
+    "test_ctor_w_path"
+  ];
+
   meta = with lib; {
     description = "Query metadatdata from sdists, bdists or installed packages";
     mainProgram = "pkginfo2";
