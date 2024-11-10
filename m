From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.globus-sdk: fix test
Date: Sun, 10 Nov 2024 13:23:37 +0000
Message-ID: <354988.patch.57fa23936966@nixpkgs.nixlore.dev>
In-Reply-To: <354988@nixpkgs.nixlore.dev>
References: <354988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354988/commits/57fa239369669a5404140eded78283bd9b487069
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/globus-sdk/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/globus-sdk/default.nix b/pkgs/development/python-modules/globus-sdk/default.nix
index 697c66e01b95..ecace1bee238 100644
--- a/pkgs/development/python-modules/globus-sdk/default.nix
+++ b/pkgs/development/python-modules/globus-sdk/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
   dependencies = [
     cryptography
     requests
