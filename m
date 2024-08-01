From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add expressive vector engine
Date: Thu, 01 Aug 2024 17:48:45 +0000
Message-ID: <331570.patch.97053262cd22@nixpkgs.nixlore.dev>
In-Reply-To: <331570@nixpkgs.nixlore.dev>
References: <331570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331570/commits/97053262cd226b1aba9595bf1142c831488773fe
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ex/expressive-vector-engine/package.nix   | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ex/expressive-vector-engine/package.nix

diff --git a/pkgs/by-name/ex/expressive-vector-engine/package.nix b/pkgs/by-name/ex/expressive-vector-engine/package.nix
new file mode 100644
index 000000000000..8cacb8881c9c
--- /dev/null
+++ b/pkgs/by-name/ex/expressive-vector-engine/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "expressive-vector-engine";
+  version = "2024-07-23";
+
+  src = fetchFromGitHub {
+    owner = "jfalcou";
+    repo = "eve";
+    rev = "df1cac9ccc510ce9841501fbbe6a166a6e7ad5ae";
+    hash = "sha256-prtzUc1hlskQPv7FI5B0PEEVsq3nolYM48DjNO+bwxU=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  doCheck = false; #TODO
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    moveToOutput "lib/*/*.cmake" "$dev"
+  '';
+
+  meta = {
+    description = ''
+      Expressive Vector Engine - SIMD in C++ Goes Brrrr
+    '';
+    # TODO maintainer, nix@greenkeypartners.io?
+  };
+})
