From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.openvino: fix build
Date: Sat, 16 Nov 2024 06:09:12 +0000
Message-ID: <356379.patch.537db941841d@nixpkgs.nixlore.dev>
In-Reply-To: <356379@nixpkgs.nixlore.dev>
References: <356379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356379/commits/537db941841d59dd3965065502e399894f969276
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openvino/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openvino/default.nix b/pkgs/development/python-modules/openvino/default.nix
index b43534bfd8af..afa5c4c43481 100644
--- a/pkgs/development/python-modules/openvino/default.nix
+++ b/pkgs/development/python-modules/openvino/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   openvino-native,
   numpy,
+  pythonPackages,
   python,
 }:
 
@@ -11,7 +12,10 @@ buildPythonPackage {
   inherit (openvino-native) version;
   format = "other";
 
-  src = openvino-native.python;
+  src =
+    (openvino-native.override {
+      python3Packages = pythonPackages;
+    }).python;
 
   propagatedBuildInputs = [ numpy ];
 
