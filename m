From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencc: use system rapidjson to fix gcc 14 error
Date: Mon, 23 Sep 2024 16:56:43 +0000
Message-ID: <344004.patch.36fed72b3bb7@nixpkgs.nixlore.dev>
In-Reply-To: <344004@nixpkgs.nixlore.dev>
References: <344004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344004/commits/36fed72b3bb7015751af5d06e519a2f55873116b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bundled rapidjson is not new enough and causes compilation
error[1] in gcc 14.

[1]: https://hydra.nixos.org/build/273250179/log
---
 pkgs/tools/text/opencc/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/tools/text/opencc/default.nix b/pkgs/tools/text/opencc/default.nix
index 5806a8ab4faf..fef7fbd9dbbb 100644
--- a/pkgs/tools/text/opencc/default.nix
+++ b/pkgs/tools/text/opencc/default.nix
@@ -5,6 +5,7 @@
   cmake,
   python3,
   opencc,
+  rapidjson,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,6 +28,15 @@ stdenv.mkDerivation rec {
       opencc # opencc_dict
     ];
 
+  buildInputs = [
+    rapidjson
+  ];
+
+  # TODO use more system dependencies
+  cmakeFlags = [
+    (lib.cmakeBool "USE_SYSTEM_RAPIDJSON" true)
+  ];
+
   meta = with lib; {
     homepage = "https://github.com/BYVoid/OpenCC";
     license = licenses.asl20;
