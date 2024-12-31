From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python312Packages.python-multipart: fix CVE-2024-53981
Date: Tue, 31 Dec 2024 14:38:12 +0000
Message-ID: <369690.patch.bb2a6df9771a@nixpkgs.nixlore.dev>
In-Reply-To: <369690@nixpkgs.nixlore.dev>
References: <369690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369690/commits/bb2a6df9771a4d46de694698efaf5e8b5915afca
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-multipart/default.nix              | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/development/python-modules/python-multipart/default.nix b/pkgs/development/python-modules/python-multipart/default.nix
index 12b1e19f2c5b..7ce47e885dac 100644
--- a/pkgs/development/python-modules/python-multipart/default.nix
+++ b/pkgs/development/python-modules/python-multipart/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch2,
   fetchPypi,
   hatchling,
   pytestCheckHook,
@@ -27,6 +28,27 @@ buildPythonPackage rec {
     hash = "sha256-BF4fmNcZwc4IXtf34e+djMyMAroCtVZtX3UhQQztWMs=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "CVE-2024-53981-part1.patch";
+      url = "https://github.com/Kludex/python-multipart/commit/9205a0ec8c646b9f705430a6bfb52bd957b76c19.patch?full_index=1";
+      # undo the move of multipart/ to python_multipart/
+      stripLen = 2;
+      extraPrefix = "multipart/";
+      includes = [ "multipart/multipart.py" ];
+      hash = "sha256-n/b4lvHuK8pUsuanD8htnjOiUYgDhX1N7yHlqatCuAg=";
+    })
+    (fetchpatch2 {
+      name = "CVE-2024-53981-part2.patch";
+      url = "https://github.com/Kludex/python-multipart/commit/c4fe4d3cebc08c660e57dd709af1ffa7059b3177.patch?full_index=1";
+      # undo the move of multipart/ to python_multipart/
+      stripLen = 2;
+      extraPrefix = "multipart/";
+      includes = [ "multipart/multipart.py" ];
+      hash = "sha256-k/9DwHWtv/srktCwaDUGoepIdgCk872OsZdcUKZ5bjg=";
+    })
+  ];
+
   nativeBuildInputs = [ hatchling ];
 
   propagatedBuildInputs = [ six ];
