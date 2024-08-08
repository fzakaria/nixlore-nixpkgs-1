From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] vs-nlm-ispc: init at 2
Date: Thu, 08 Aug 2024 22:34:40 +0000
Message-ID: <333321.patch.6c04652313cc@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/6c04652313ccee8206e934c50b87eff2f0470c1b
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vs/vs-nlm-ispc/package.nix | 54 +++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/vs/vs-nlm-ispc/package.nix

diff --git a/pkgs/by-name/vs/vs-nlm-ispc/package.nix b/pkgs/by-name/vs/vs-nlm-ispc/package.nix
new file mode 100644
index 000000000000..041ada9535a1
--- /dev/null
+++ b/pkgs/by-name/vs/vs-nlm-ispc/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  hostPlatform,
+  cmake,
+  pkg-config,
+  ispc,
+  vapoursynth,
+  zimg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vs-nlm-ispc";
+  version = "2";
+
+  src = fetchFromGitHub {
+    owner = "AmusementClub";
+    repo = "vs-nlm-ispc";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-lP/6a83Sy+R4umt2GiZnB/to/x6jjGOChgUFQZQUwz4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    ispc
+  ];
+
+  buildInputs = [
+    vapoursynth
+    zimg
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_ISPC_INSTRUCTION_SETS" (
+      if hostPlatform.isx86_64 then "sse2-i32x4;avx1-i32x4;avx2-i32x8" else "neon-i32x4"
+    ))
+    (lib.cmakeFeature "CMAKE_ISPC_FLAGS" "--opt=fast-math")
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "\''${VS_LIBDIR}" "lib"
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: vs-nlm-ispc";
+    homepage = "https://github.com/AmusementClub/vs-nlm-ispc";
+    license = with lib.licenses; [ gpl3 ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = with lib.platforms; x86_64 ++ aarch64;
+  };
+})
