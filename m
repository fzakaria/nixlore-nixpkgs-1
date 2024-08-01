From: "abalu" <abalu@greenkeypartners.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] expressive-vector-engine: Init at v2023.02.15
Date: Thu, 01 Aug 2024 18:12:47 +0000
Message-ID: <331575.patch.e7390bc946fd@nixpkgs.nixlore.dev>
In-Reply-To: <331575@nixpkgs.nixlore.dev>
References: <331575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331575/commits/e7390bc946fd00918e429f13a6cd47b1472cf198
X-GitHub-Login: asishbalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ex/expressive-vector-engine/package.nix   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ex/expressive-vector-engine/package.nix

diff --git a/pkgs/by-name/ex/expressive-vector-engine/package.nix b/pkgs/by-name/ex/expressive-vector-engine/package.nix
new file mode 100644
index 000000000000..20fef9965f04
--- /dev/null
+++ b/pkgs/by-name/ex/expressive-vector-engine/package.nix
@@ -0,0 +1,41 @@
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
+  version = finalAttrs.src.rev;
+
+  src = fetchFromGitHub {
+    owner = "jfalcou";
+    repo = "eve";
+    rev = "v2023.02.15";
+    hash = "sha256-k7dDtLR9PoJp9SR0z4j6uNwm8JOJQiHXbr09kXtRJ7g=";
+  };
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
+  meta = {
+    description = ''
+      Expressive Vector Engine - SIMD in C++ Goes Brrrr
+    '';
+    # TODO maintainer, nix@greenkeypartners.io?
+  };
+})
