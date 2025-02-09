From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aria2p: Change python3Packages.appdirs to python3Packages.platformdirs in dependencies
Date: Sun, 09 Feb 2025 22:44:21 +0000
Message-ID: <380746.patch.9208cef238e9@nixpkgs.nixlore.dev>
In-Reply-To: <380746@nixpkgs.nixlore.dev>
References: <380746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380746/commits/9208cef238e9c54bf7f5a1b8a480b4aa3dc298ea
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs commit 5f91e2ea808e5fb2757d1ddb677a4c2c75d367a0 updated aria2p
from 0.12.0 to 0.12.1, breaking the build. The changelog for 0.12.1
(https://github.com/pawamoy/aria2p/blob/0.12.1/CHANGELOG.md) shows upstream
changed from the appdirs package to platformdirs, but this change
wasn't made in the above nixpkgs commit.
---
 pkgs/development/python-modules/aria2p/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
index 74ffe5b6b8ba..19e589186fc9 100644
--- a/pkgs/development/python-modules/aria2p/default.nix
+++ b/pkgs/development/python-modules/aria2p/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   pythonOlder,
   pdm-backend,
-  appdirs,
   loguru,
+  platformdirs,
   requests,
   setuptools,
   toml,
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   build-system = [ pdm-backend ];
 
   dependencies = [
-    appdirs
     loguru
+    platformdirs
     requests
     setuptools # for pkg_resources
     toml
