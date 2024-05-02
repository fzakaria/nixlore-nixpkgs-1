From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_python312Packages.elkm1-lib=C2=A3:_refactor?=
Date: Thu, 02 May 2024 07:20:08 +0000
Message-ID: <308453.patch.8420cea0746d@nixpkgs.nixlore.dev>
In-Reply-To: <308453@nixpkgs.nixlore.dev>
References: <308453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308453/commits/8420cea0746d01950418def1778096d9aa78c8de
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/elkm1-lib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/elkm1-lib/default.nix b/pkgs/development/python-modules/elkm1-lib/default.nix
index f64cbda4885b..534a32540290 100644
--- a/pkgs/development/python-modules/elkm1-lib/default.nix
+++ b/pkgs/development/python-modules/elkm1-lib/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "elkm1-lib";
   version = "2.2.6";
-  format = "pyproject";
+  pyproject = true;
 
   disabled = pythonOlder "3.9";
 
@@ -24,11 +24,11 @@ buildPythonPackage rec {
     hash = "sha256-5Jmn/ywyg6fmp0ZxPf79ET+JWPF4VjDJMwj/qU6ckS0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     async-timeout
     pyserial-asyncio
   ];
