From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] vapoursynth-dfttest: init at unstable-2022-04-15
Date: Thu, 08 Aug 2024 22:34:45 +0000
Message-ID: <333321.patch.6ef89f3d1480@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/6ef89f3d148047bbce9b593fb021d9b2e1404bba
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-dfttest/package.nix        | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-dfttest/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-dfttest/package.nix b/pkgs/by-name/va/vapoursynth-dfttest/package.nix
new file mode 100644
index 000000000000..a444971af9f5
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-dfttest/package.nix
@@ -0,0 +1,49 @@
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
+stdenv.mkDerivation {
+  pname = "vapoursynth-dfttest";
+  version = "unstable-2022-04-15";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfVapourSynthEvolution";
+    repo = "VapourSynth-DFTTest";
+    rev = "bc5e0186a7f309556f20a8e9502f2238e39179b8";
+    hash = "sha256-HGk9yrs6T3LAP0I5GPt9b4LwldXtQDG277ffX6xMr/4=";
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
+    description = "Plugin for VapourSynth: dfttest";
+    homepage = "https://github.com/HomeOfVapourSynthEvolution/VapourSynth-DFTTest";
+    license = with lib.licenses; [
+      gpl3Plus
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+}
