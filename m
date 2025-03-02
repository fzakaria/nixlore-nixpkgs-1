From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.15.7 -> 3.15.19
Date: Sun, 02 Mar 2025 20:46:28 +0000
Message-ID: <386467.patch.5b6318d2727b@nixpkgs.nixlore.dev>
In-Reply-To: <386467@nixpkgs.nixlore.dev>
References: <386467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386467/commits/5b6318d2727b26f82f8c926e662c54f79ac0295c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Flexget/Flexget/releases/tag/v3.15.19
---
 pkgs/by-name/fl/flexget/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 5218360a902f..53bcb35c44d0 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "flexget";
-  version = "3.15.7";
+  version = "3.15.19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${version}";
-    hash = "sha256-vMg4HimS+/QSbuwwVfKAroux8VHrKsm1wPGZDWN33g8=";
+    hash = "sha256-4YfBTlmwWFfSMjFA2FIRB6gNQ+BNKQNZIWmzageV1RM=";
   };
 
   pythonRelaxDeps = true;
@@ -49,6 +49,7 @@ python3Packages.buildPythonApplication rec {
     rpyc
     sqlalchemy
     zstandard
+    pillow
 
     # WebUI requirements
     cherrypy
@@ -100,6 +101,7 @@ python3Packages.buildPythonApplication rec {
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
     python3Packages.pytest-vcr
+    python3Packages.pytest-xdist
     python3Packages.paramiko
   ];
 
