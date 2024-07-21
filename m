From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python312Packages.hikari: drop useless pytest-runner, use pytest-cov-sub
Date: Sun, 21 Jul 2024 14:20:15 +0000
Message-ID: <328922.patch.3bb5ba4b34ce@nixpkgs.nixlore.dev>
In-Reply-To: <328922@nixpkgs.nixlore.dev>
References: <328922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328922/commits/3bb5ba4b34ce56b404ce950985e85d25696723d9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hikari/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/hikari/default.nix b/pkgs/development/python-modules/hikari/default.nix
index 026176e7a7b8..dbc853b926aa 100644
--- a/pkgs/development/python-modules/hikari/default.nix
+++ b/pkgs/development/python-modules/hikari/default.nix
@@ -4,13 +4,12 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
-  pytest-runner,
   aiohttp,
   attrs,
   multidict,
   colorlog,
   pynacl,
-  pytest-cov,
+  pytest-cov-stub,
   pytest-randomly,
   pytest-asyncio,
   mock,
@@ -52,9 +51,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    pytest-runner
     pytest-asyncio
-    pytest-cov
+    pytest-cov-stub
     pytest-randomly
     mock
   ];
