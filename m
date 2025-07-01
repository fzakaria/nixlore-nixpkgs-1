From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.python3-application: Add passthru.updateScript
Date: Tue, 01 Jul 2025 13:50:52 +0000
Message-ID: <421509.patch.23ee725f160c@nixpkgs.nixlore.dev>
In-Reply-To: <421509@nixpkgs.nixlore.dev>
References: <421509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421509/commits/23ee725f160c7a1feddc27c2b917c9c160c75671
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python3-application/default.nix           | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/python3-application/default.nix b/pkgs/development/python-modules/python3-application/default.nix
index b83b5fb49306..86535ce3fe74 100644
--- a/pkgs/development/python-modules/python3-application/default.nix
+++ b/pkgs/development/python-modules/python3-application/default.nix
@@ -3,6 +3,7 @@
   isPy3k,
   buildPythonPackage,
   fetchFromGitHub,
+  gitUpdater,
   zope-interface,
   twisted,
 }:
@@ -28,6 +29,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "application" ];
 
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "release-";
+  };
+
   meta = with lib; {
     description = "Collection of modules that are useful when building python applications";
     homepage = "https://github.com/AGProjects/python3-application";
