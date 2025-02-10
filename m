From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python313Packages.aiohttp-apispec: fix build by replacing removed loop pytest fixture with event_loop
Date: Mon, 10 Feb 2025 14:15:51 +0000
Message-ID: <380908.patch.e512915e2a16@nixpkgs.nixlore.dev>
In-Reply-To: <380908@nixpkgs.nixlore.dev>
References: <380908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380908/commits/e512915e2a16762b1827e498ea35be4613762cd1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiohttp-apispec/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/aiohttp-apispec/default.nix b/pkgs/development/python-modules/aiohttp-apispec/default.nix
index 95d1ee3d3010..f0aa60cd4028 100644
--- a/pkgs/development/python-modules/aiohttp-apispec/default.nix
+++ b/pkgs/development/python-modules/aiohttp-apispec/default.nix
@@ -26,6 +26,12 @@ buildPythonPackage rec {
     hash = "sha256-C+/M25oCLTNGGEUj2EyXn3UjcvPvDYFmmUW8IOoF1uU=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/conftest.py \
+      --replace-fail 'aiohttp_app(loop,' 'aiohttp_app(event_loop,' \
+      --replace-fail 'return loop.run_until_complete' 'return event_loop.run_until_complete'
+  '';
+
   propagatedBuildInputs = [
     aiohttp
     apispec
