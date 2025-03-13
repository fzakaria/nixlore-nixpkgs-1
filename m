From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] stratis-cli: 3.8.0 -> 3.8.1
Date: Thu, 13 Mar 2025 02:15:27 +0000
Message-ID: <389415.patch.227cc6ec7328@nixpkgs.nixlore.dev>
In-Reply-To: <389415@nixpkgs.nixlore.dev>
References: <389415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389415/commits/227cc6ec73285aee55c41472c3158c7743923aeb
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stratis-storage/stratis-cli/compare/refs/tags/v3.8.0...refs/tags/v3.8.1
---
 pkgs/by-name/st/stratis-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stratis-cli/package.nix b/pkgs/by-name/st/stratis-cli/package.nix
index 9f31590abc0d..d63f3e442dd0 100644
--- a/pkgs/by-name/st/stratis-cli/package.nix
+++ b/pkgs/by-name/st/stratis-cli/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "stratis-cli";
-  version = "3.8.0";
+  version = "3.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stratis-storage";
     repo = "stratis-cli";
     tag = "v${version}";
-    hash = "sha256-hbkklUX8QHGl9O+0Bcem6nbwyp6jbzFz5YtArh0W0oE=";
+    hash = "sha256-zyby53QEC9txH/EP0plV4vUg9fRV6tZJtdQEWQ2iKCA=";
   };
 
   build-system = with python3Packages; [
@@ -42,6 +42,8 @@ python3Packages.buildPythonApplication rec {
 
   pythonImportsCheck = [ "stratis_cli" ];
 
+  env.STRATIS_STRICT_POOL_FEATURES = "1"; # required for unit tests
+
   passthru.tests = nixosTests.stratis;
 
   meta = with lib; {
