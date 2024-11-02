From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.rustworkx: enable tests
Date: Sat, 02 Nov 2024 13:41:18 +0000
Message-ID: <353123.patch.897f4ea6eb52@nixpkgs.nixlore.dev>
In-Reply-To: <353123@nixpkgs.nixlore.dev>
References: <353123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353123/commits/897f4ea6eb52175eade45f89d23736177829c50f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rustworkx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index 8cda7ed35704..d2ee15fa36b1 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -13,6 +13,7 @@
   libiconv,
   stdenv,
   lib,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -45,12 +46,17 @@ buildPythonPackage rec {
 
   buildInputs = [ numpy ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     fixtures
     networkx
+    pytestCheckHook
     testtools
   ];
 
+  preCheck = ''
+    rm -r rustworkx
+  '';
+
   pythonImportsCheck = [ "rustworkx" ];
 
   meta = with lib; {
