From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] vapoursynth-bm3d: init at 9
Date: Thu, 08 Aug 2024 22:34:35 +0000
Message-ID: <333321.patch.35f4b037ce58@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/35f4b037ce5883f52e53c5aed21b7e268c607752
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth-bm3d/package.nix | 46 ++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-bm3d/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-bm3d/package.nix b/pkgs/by-name/va/vapoursynth-bm3d/package.nix
new file mode 100644
index 000000000000..0564c461d4ee
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-bm3d/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vapoursynth,
+  fftwSinglePrec,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vapoursynth-bm3d";
+  version = "9";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfVapourSynthEvolution";
+    repo = "VapourSynth-BM3D";
+    rev = "refs/tags/r${finalAttrs.version}";
+    hash = "sha256-i7Kk7uFt2Wo/EWpVkGyuYgGZxBuQgOT3JM+WCFPHVrc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    vapoursynth
+    fftwSinglePrec
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "vapoursynth_dep.get_pkgconfig_variable('libdir')" "get_option('libdir')"
+  '';
+
+  meta = {
+    inherit (vapoursynth.meta) platforms;
+    description = "Plugin for VapourSynth: bm3d";
+    homepage = "https://github.com/HomeOfVapourSynthEvolution/VapourSynth-BM3D";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ snaki ];
+  };
+})
