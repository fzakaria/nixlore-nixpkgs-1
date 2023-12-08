From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/38] openvino: fix build by providing ocl-icd for libOpenCL.so.1
Date: Fri, 08 Dec 2023 23:52:59 +0000
Message-ID: <273040.patch.75cac5d64d52@nixpkgs.nixlore.dev>
In-Reply-To: <273040@nixpkgs.nixlore.dev>
References: <273040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273040/commits/75cac5d64d5281175459dd8b76f1b701e2975014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 807a4c7b82731359b9171b951a39b76d91951e7b)
---
 pkgs/development/libraries/openvino/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openvino/default.nix b/pkgs/development/libraries/openvino/default.nix
index 6ff2be8ddbd6..26fac012948d 100644
--- a/pkgs/development/libraries/openvino/default.nix
+++ b/pkgs/development/libraries/openvino/default.nix
@@ -18,6 +18,7 @@
 # runtime
 , libusb1
 , libxml2
+, ocl-icd
 , opencv
 , protobuf
 , pugixml
@@ -134,6 +135,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     libxml2
+    ocl-icd
     opencv.cxxdev
     protobuf
     pugixml
