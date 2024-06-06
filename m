From: "Oliver Breitwieser" <oliver.breitwieser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] azure-extensions.rdbms-connect: init at 1.0.6
Date: Thu, 06 Jun 2024 21:16:42 +0000
Message-ID: <317833.patch.959669b18e0f@nixpkgs.nixlore.dev>
In-Reply-To: <317833@nixpkgs.nixlore.dev>
References: <317833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317833/commits/959669b18e0f7958c162981bdb38df3f82ee4887
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/azure-cli/extensions-manual.nix     | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/azure-cli/extensions-manual.nix b/pkgs/tools/admin/azure-cli/extensions-manual.nix
index 1ae9845f2d45..3e2c25c205b6 100644
--- a/pkgs/tools/admin/azure-cli/extensions-manual.nix
+++ b/pkgs/tools/admin/azure-cli/extensions-manual.nix
@@ -1,5 +1,7 @@
-{ mkAzExtension
-, python3Packages
+{
+  mkAzExtension,
+  mycli,
+  python3Packages,
 }:
 
 {
@@ -9,8 +11,21 @@
     url = "https://github.com/Azure/azure-devops-cli-extension/releases/download/20240206.1/azure_devops-${version}-py2.py3-none-any.whl";
     sha256 = "658a2854d8c80f874f9382d421fa45abf6a38d00334737dda006f8dec64cf70a";
     description = "Tools for managing Azure DevOps";
+    propagatedBuildInputs = with python3Packages; [ distro ];
+  };
+
+  rdbms-connect = mkAzExtension rec {
+    pname = "rdbms-connect";
+    version = "1.0.6";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/rdbms_connect-${version}-py2.py3-none-any.whl";
+    sha256 = "49cbe8d9b7ea07a8974a29ad90247e864ed798bed5f28d0e3a57a4b37f5939e7";
+    description = "Support for testing connection to Azure Database for MySQL & PostgreSQL servers";
     propagatedBuildInputs = with python3Packages; [
-      distro
+      mycli
+      pgcli
+      psycopg2
+      pymysql
+      setproctitle
     ];
   };
 
