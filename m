From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.scim2-tester: fix build
Date: Wed, 12 Feb 2025 10:52:38 +0000
Message-ID: <381426.patch.41a6a8957404@nixpkgs.nixlore.dev>
In-Reply-To: <381426@nixpkgs.nixlore.dev>
References: <381426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381426/commits/41a6a8957404830427c65ac7e8d9ba9562da49f4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-tester/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 2125a7706e86..29a4853f8a5f 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -9,6 +9,7 @@
   werkzeug,
   scim2-server,
   pytest-httpserver,
+  cacert,
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,7 @@ buildPythonPackage rec {
     werkzeug
     scim2-server
     pytest-httpserver
+    cacert
   ] ++ optional-dependencies.httpx;
 
   pythonImportsCheck = [ "scim2_tester" ];
