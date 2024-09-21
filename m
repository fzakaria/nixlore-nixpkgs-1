From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python312Packages.docker: fix tests
Date: Sat, 21 Sep 2024 04:28:36 +0000
Message-ID: <343421.patch.3bd454d384bc@nixpkgs.nixlore.dev>
In-Reply-To: <343421@nixpkgs.nixlore.dev>
References: <343421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343421/commits/3bd454d384bc98193567d000666314875528c061
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docker/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
index 59ab52857824..4ed5c9c113dc 100644
--- a/pkgs/development/python-modules/docker/default.nix
+++ b/pkgs/development/python-modules/docker/default.nix
@@ -16,6 +16,7 @@
 
   # optional-dependenices
   paramiko,
+  pynacl,  # optional in paramiko, required here
   websocket-client,
 
   # tests
@@ -57,7 +58,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+    paramiko
+    pynacl
+    websocket-client
+  ];
 
   pytestFlagsArray = [ "tests/unit" ];
 
