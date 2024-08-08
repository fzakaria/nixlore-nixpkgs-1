From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] vapoursynth-wnnm: init at unstable-2023-07-07
Date: Thu, 08 Aug 2024 22:34:46 +0000
Message-ID: <333321.patch.48328a7a34fa@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/48328a7a34fa3c8febb4a13680b5caa6d294a166
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth-wnnm/package.nix | 72 ++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-wnnm/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-wnnm/package.nix b/pkgs/by-name/va/vapoursynth-wnnm/package.nix
new file mode 100644
index 000000000000..5442411a9d95
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-wnnm/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  mkl,
+  vapoursynth,
+  zimg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vapoursynth-wnnm";
+  version = "unstable-2023-07-07";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "WolframRhodium";
+      repo = "VapourSynth-WNNM";
+      rev = "a8977b4365841bb27c232383cd9a306f70ef9f99";
+      name = "${finalAttrs.pname}-source";
+      hash = "sha256-B4jvl+Lu724QofDbKQObdcpQdlb8KQ2szAp780J9SUY=";
+    })
+    (fetchFromGitHub {
+      owner = "vectorclass";
+      repo = "version2";
+      rev = "refs/tags/v2.02.01";
+      name = "vectorclass";
+      hash = "sha256-45qt0vGz6ibEmcoPZDOeroSivoVnFkvMEihjXJXa8lU=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    (mkl.override { enableStatic = true; })
+    vapoursynth
+    zimg
+  ];
+
+  sourceRoot = "${finalAttrs.pname}-source";
+
+  preConfigure = ''
+    cmakeFlagsArray=(${lib.escapeShellArg (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffast-math -mavx2 -mfma")})
+  '';
+
+  cmakeFlags = [
+    (lib.cmakeFeature "VCL_HOME" (toString (lib.last finalAttrs.srcs)))
+    (lib.cmakeFeature "MKL_LINK" "static")
+    (lib.cmakeFeature "MKL_INTERFACE" "lp64")
+    (lib.cmakeFeature "MKL_THREADING" "sequential")
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${VS_LIBDIR}" "lib"
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: wnnm";
+    homepage = "https://github.com/WolframRhodium/VapourSynth-WNNM";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+})
