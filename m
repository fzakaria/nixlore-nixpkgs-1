From: "Yoann Beaugnon" <yoann@beaugnon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.oslo-log: use stestrCheckHook instead of pytestCheckHook
Date: Fri, 26 Jan 2024 21:47:47 +0000
Message-ID: <284113.patch.434e0536f1a3@nixpkgs.nixlore.dev>
In-Reply-To: <284113@nixpkgs.nixlore.dev>
References: <284113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284113/commits/434e0536f1a3d64975bbbb87917b16d932b277b4
X-GitHub-Login: YBeaugnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oslo-log/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oslo-log/default.nix b/pkgs/development/python-modules/oslo-log/default.nix
index 64df3dc82e47..fd5e88c7ccde 100644
--- a/pkgs/development/python-modules/oslo-log/default.nix
+++ b/pkgs/development/python-modules/oslo-log/default.nix
@@ -11,7 +11,7 @@
 , pbr
 , pyinotify
 , python-dateutil
-, pytestCheckHook
+, stestrCheckHook
 , pythonOlder
 }:
 
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     eventlet
     oslotest
-    pytestCheckHook
+    stestrCheckHook
   ];
 
   disabledTests = [
