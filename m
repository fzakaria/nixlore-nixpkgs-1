From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python312Packages.dataprep-ml: relax dependency on numpy
Date: Sat, 01 Feb 2025 20:40:31 +0000
Message-ID: <378636.patch.86d4992360bf@nixpkgs.nixlore.dev>
In-Reply-To: <378636@nixpkgs.nixlore.dev>
References: <378636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378636/commits/86d4992360bfaed67e6f8bf864a47e60e3b92943
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataprep-ml/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dataprep-ml/default.nix b/pkgs/development/python-modules/dataprep-ml/default.nix
index df952df2bd0a..a041d06a2711 100644
--- a/pkgs/development/python-modules/dataprep-ml/default.nix
+++ b/pkgs/development/python-modules/dataprep-ml/default.nix
@@ -39,7 +39,10 @@ buildPythonPackage rec {
     hash = "sha256-pZhHlNcQJLBww7ur2Z6Yb2IdbRsBtjzQAzfa4UzGKt4=";
   };
 
-  pythonRelaxDeps = [ "pydantic" ];
+  pythonRelaxDeps = [
+    "pydantic"
+    "numpy"
+  ];
 
   nativeBuildInputs = [
     poetry-core
