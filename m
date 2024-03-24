From: "itslychee" <itslychee@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.jishaku: update attributes
Date: Sun, 24 Mar 2024 12:37:56 +0000
Message-ID: <298617.patch.8b3d5801867c@nixpkgs.nixlore.dev>
In-Reply-To: <298617@nixpkgs.nixlore.dev>
References: <298617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298617/commits/8b3d5801867c185d5eb51cc2dcaeed11bb63afde
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the recent `build-system` and `dependencies` changes
made to the python wrapper for clarity.
---
 pkgs/development/python-modules/jishaku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jishaku/default.nix b/pkgs/development/python-modules/jishaku/default.nix
index a5bf87fbdd4a..4501ffc68e6b 100644
--- a/pkgs/development/python-modules/jishaku/default.nix
+++ b/pkgs/development/python-modules/jishaku/default.nix
@@ -39,9 +39,9 @@ buildPythonPackage rec {
       --replace-fail '"/bin/bash"' '"${lib.getExe bash}"'
   '';
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     discordpy
     click
     braceexpand
