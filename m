From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-cli-extensions.containerapp: init at 0.3.53
Date: Sat, 13 Jul 2024 23:47:52 +0000
Message-ID: <326954.patch.bdc99383543f@nixpkgs.nixlore.dev>
In-Reply-To: <326954@nixpkgs.nixlore.dev>
References: <326954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326954/commits/bdc99383543f4e2615877341d2fe4bc04467fcc1
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 6bd86c7a0a7e..e401c11b0778 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -21,6 +21,19 @@
     meta.maintainers = with lib.maintainers; [ katexochen ];
   };
 
+  containerapp = mkAzExtension rec {
+    pname = "containerapp";
+    version = "0.3.53";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/containerapp-${version}-py2.py3-none-any.whl";
+    sha256 = "f9b4f3928469efcc1bfbc98cd906d9d92e72617e5c21cf3ade8b37651607c3e1";
+    description = "Microsoft Azure Command-Line Tools Containerapp Extension";
+    propagatedBuildInputs = with python3Packages; [
+      docker
+      pycomposefile
+    ];
+    meta.maintainers = with lib.maintainers; [ giggio ];
+  };
+
   rdbms-connect = mkAzExtension rec {
     pname = "rdbms-connect";
     version = "1.0.6";
