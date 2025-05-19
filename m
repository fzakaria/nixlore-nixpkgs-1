From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.magika: correct meta.mainProgram
Date: Mon, 19 May 2025 16:51:28 +0000
Message-ID: <408789.patch.c909f2c1669e@nixpkgs.nixlore.dev>
In-Reply-To: <408789@nixpkgs.nixlore.dev>
References: <408789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408789/commits/c909f2c1669e85e25b85183c086524faac9728ba
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`magika` only prints a warning that you should use `magia-python-client` instead.
---
 pkgs/development/python-modules/magika/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/magika/default.nix b/pkgs/development/python-modules/magika/default.nix
index dde6632ea025..0fea5a1e6e26 100644
--- a/pkgs/development/python-modules/magika/default.nix
+++ b/pkgs/development/python-modules/magika/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/magika";
     license = licenses.asl20;
     maintainers = with maintainers; [ mihaimaruseac ];
-    mainProgram = "magika";
+    mainProgram = "magika-python-client";
     # Currently, disabling on AArch64 as it onnx runtime crashes on ofborg
     broken = stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux;
   };
