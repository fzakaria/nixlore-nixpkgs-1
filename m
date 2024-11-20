From: "Mitchell Pleune" <mitchell.pleune@magna.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime cuda support fix dlopen path
Date: Wed, 20 Nov 2024 20:39:52 +0000
Message-ID: <357656.patch.ed1db774f090@nixpkgs.nixlore.dev>
In-Reply-To: <357656@nixpkgs.nixlore.dev>
References: <357656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357656/commits/ed1db774f090570cc5fd023487f2b0e4a1999756
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

onnxruntime loads some libraries at runtime with dlopen, and needs to
know where in the nix store to look for them.
---
 pkgs/development/libraries/onnxruntime/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
index 93a8e7c65a1c..7ae6315af6fe 100644
--- a/pkgs/development/libraries/onnxruntime/default.nix
+++ b/pkgs/development/libraries/onnxruntime/default.nix
@@ -229,6 +229,11 @@ effectiveStdenv.mkDerivation rec {
   postPatch = ''
     substituteInPlace cmake/libonnxruntime.pc.cmake.in \
       --replace-fail '$'{prefix}/@CMAKE_INSTALL_ @CMAKE_INSTALL_
+
+    # https://github.com/microsoft/onnxruntime/blob/c4f3742bb456a33ee9c826ce4e6939f8b84ce5b0/onnxruntime/core/platform/env.h#L249
+    substituteInPlace onnxruntime/core/platform/env.h --replace-fail \
+      "GetRuntimePath() const { return PathString(); }" \
+      "GetRuntimePath() const { return PathString(\"$out/lib/\"); }"
   '' + lib.optionalString (effectiveStdenv.hostPlatform.system == "aarch64-linux") ''
     # https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1663028691
     rm -v onnxruntime/test/optimizer/nhwc_transformer_test.cc
