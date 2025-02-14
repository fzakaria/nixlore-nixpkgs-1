From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enocean: remove enum-compat
Date: Fri, 14 Feb 2025 22:32:02 +0000
Message-ID: <382155.patch.b5c3315a3321@nixpkgs.nixlore.dev>
In-Reply-To: <382155@nixpkgs.nixlore.dev>
References: <382155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382155/commits/b5c3315a3321bce5cfb2c56e3f5dd72f513a4675
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enocean/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enocean/default.nix b/pkgs/development/python-modules/enocean/default.nix
index c383172fca31..7e56beb56d68 100644
--- a/pkgs/development/python-modules/enocean/default.nix
+++ b/pkgs/development/python-modules/enocean/default.nix
@@ -3,10 +3,15 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch2,
+
+  # build-system
   setuptools,
+
+  # dependencies
   beautifulsoup4,
-  enum-compat,
   pyserial,
+
+  # tests
   pytestCheckHook,
 }:
 
@@ -32,9 +37,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRemoveDeps = [ "enum-compat" ];
+
   dependencies = [
     beautifulsoup4
-    enum-compat
     pyserial
   ];
 
