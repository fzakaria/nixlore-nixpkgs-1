From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python-dbusmock: add withSystemd option
Date: Fri, 09 May 2025 13:40:48 +0000
Message-ID: <405581.patch.78b34f3cdd5d@nixpkgs.nixlore.dev>
In-Reply-To: <405581@nixpkgs.nixlore.dev>
References: <405581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405581/commits/78b34f3cdd5d1bf6f348b2ae765d40aea5200a42
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-dbusmock/default.nix               | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index 18cd8884ee1f..e611570b0e1b 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   runCommand,
@@ -18,6 +19,8 @@
   bluez,
   networkmanager,
   pytestCheckHook,
+
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform networkmanager,
 }:
 
 let
@@ -47,15 +50,18 @@ buildPythonPackage rec {
 
   dependencies = [ dbus-python ];
 
-  nativeCheckInputs = [
-    dbus
-    gobject-introspection
-    pygobject3
-    bluez
-    pbap-client
-    networkmanager
-    pytestCheckHook
-  ];
+  nativeCheckInputs =
+    [
+      dbus
+      gobject-introspection
+      pygobject3
+      bluez
+      pbap-client
+    ]
+    ++ lib.optional withSystemd networkmanager
+    ++ [
+      pytestCheckHook
+    ];
 
   disabledTests = [
     # wants to call upower, which is a reverse-dependency
@@ -65,6 +71,10 @@ buildPythonPackage rec {
     "test_session_service_activation"
   ];
 
+  passthru = {
+    features = { inherit withSystemd; };
+  };
+
   meta = with lib; {
     changelog = "https://github.com/martinpitt/python-dbusmock/releases/tag/${src.tag}";
     description = "Mock D-Bus objects for tests";
