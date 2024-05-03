From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.online-judge-tools: refactor
Date: Fri, 03 May 2024 14:10:42 +0000
Message-ID: <308810.patch.efdb33a49cb3@nixpkgs.nixlore.dev>
In-Reply-To: <308810@nixpkgs.nixlore.dev>
References: <308810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308810/commits/efdb33a49cb3c3bd833d4b8bb5e43c9a457235f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/online-judge-tools/default.nix      | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/online-judge-tools/default.nix b/pkgs/development/python-modules/online-judge-tools/default.nix
index 272c03f2b63a..23e9a259be02 100644
--- a/pkgs/development/python-modules/online-judge-tools/default.nix
+++ b/pkgs/development/python-modules/online-judge-tools/default.nix
@@ -6,12 +6,13 @@
   online-judge-api-client,
   packaging,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "online-judge-tools";
   version = "12.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "online-judge-tools";
@@ -20,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-m6V4Sq3yU/KPnbpA0oCLI/qaSrAPA6TutcBL5Crb/Cc=";
   };
 
+  build-system = [ setuptools ];
+
   dependencies = [
     colorama
     online-judge-api-client
@@ -27,6 +30,11 @@ buildPythonPackage rec {
     requests
   ];
 
+  pythonImportsCheck = [
+    "onlinejudge"
+    "onlinejudge_command"
+  ];
+
   # Requires internet access
   doCheck = false;
 
