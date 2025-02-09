From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.manim: fix build
Date: Sun, 09 Feb 2025 03:26:44 +0000
Message-ID: <380526.patch.0304b73bbf1d@nixpkgs.nixlore.dev>
In-Reply-To: <380526@nixpkgs.nixlore.dev>
References: <380526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380526/commits/0304b73bbf1d56936aefbe7916722eda0435706c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/manim/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/manim/default.nix b/pkgs/development/python-modules/manim/default.nix
index 0fb223a910ca..d4f476145303 100644
--- a/pkgs/development/python-modules/manim/default.nix
+++ b/pkgs/development/python-modules/manim/default.nix
@@ -6,6 +6,7 @@
 
   # build-system
   poetry-core,
+  setuptools,
 
   # buildInputs
   cairo,
@@ -197,6 +198,7 @@ buildPythonPackage rec {
 
   build-system = [
     poetry-core
+    setuptools
   ];
 
   patches = [ ./pytest-report-header.patch ];
