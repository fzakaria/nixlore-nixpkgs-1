From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.influxdb3-python: add optional-dependencies
Date: Fri, 15 Nov 2024 08:02:19 +0000
Message-ID: <356094.patch.b9df40ab0c6d@nixpkgs.nixlore.dev>
In-Reply-To: <356094@nixpkgs.nixlore.dev>
References: <356094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356094/commits/b9df40ab0c6d75c4d17851fbb58dcd8839b73744
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/influxdb3-python/default.nix       | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/influxdb3-python/default.nix b/pkgs/development/python-modules/influxdb3-python/default.nix
index 6c96217d9efd..9abc6fb3473a 100644
--- a/pkgs/development/python-modules/influxdb3-python/default.nix
+++ b/pkgs/development/python-modules/influxdb3-python/default.nix
@@ -8,6 +8,8 @@
   pythonOlder,
   reactivex,
   setuptools,
+  pandas,
+  polars,
   urllib3,
 }:
 
@@ -35,6 +37,15 @@ buildPythonPackage rec {
     urllib3
   ];
 
+  optional-dependencies = {
+    pandas = [ pandas ];
+    polars = [ polars ];
+    dataframe = [
+      pandas
+      polars
+    ];
+  };
+
   # Missing ORC support
   # https://github.com/NixOS/nixpkgs/issues/212863
   # nativeCheckInputs = [
