From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.dbt-common: relax protobuf
Date: Wed, 16 Oct 2024 22:49:21 +0000
Message-ID: <349155.patch.dd9cebba8151@nixpkgs.nixlore.dev>
In-Reply-To: <349155@nixpkgs.nixlore.dev>
References: <349155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349155/commits/dd9cebba8151d983b2638fde8f65f17eb9c110be
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-common/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbt-common/default.nix b/pkgs/development/python-modules/dbt-common/default.nix
index 0bb43248db08..b97f071343e3 100644
--- a/pkgs/development/python-modules/dbt-common/default.nix
+++ b/pkgs/development/python-modules/dbt-common/default.nix
@@ -36,7 +36,10 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "agate" ];
+  pythonRelaxDeps = [
+    "protobuf"
+    "agate"
+  ];
 
   dependencies = [
     agate
