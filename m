From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devpi-client: 7.1.0 -> 7.2.0
Date: Mon, 28 Oct 2024 22:44:48 +0000
Message-ID: <351991.patch.4042fbb1597e@nixpkgs.nixlore.dev>
In-Reply-To: <351991@nixpkgs.nixlore.dev>
References: <351991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351991/commits/4042fbb1597e1bfc70843b3e2f6e9720efc9e79b
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add passthru.updateScript
---
 pkgs/development/tools/devpi-client/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
index b24300558958..ef2584ab99e9 100644
--- a/pkgs/development/tools/devpi-client/default.nix
+++ b/pkgs/development/tools/devpi-client/default.nix
@@ -5,17 +5,18 @@
   glibcLocales,
   python3,
   fetchPypi,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "devpi-client";
-  version = "7.1.0";
+  version = "7.2.0";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "devpi_client";
+    pname = "devpi-client";
     inherit version;
-    hash = "sha256-NwbhrojxOJSpDvMk0MbAGCbjmS8z2g1ynW6zzgVvy/M=";
+    hash = "sha256-wUM2hFjDh4unvuah2bQY4uZZVxo4VmFPWNdriigmnXs=";
   };
 
   build-system = with python3.pkgs; [
@@ -66,6 +67,8 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "devpi" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Client for devpi, a pypi index server and packaging meta tool";
     homepage = "http://doc.devpi.net";
