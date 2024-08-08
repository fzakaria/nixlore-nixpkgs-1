From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] vapoursynth-knlmeanscl: init at unstable-2023-06-05
Date: Thu, 08 Aug 2024 22:34:39 +0000
Message-ID: <333321.patch.1e2ee48fb1a3@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/1e2ee48fb1a3dbd82b0ef0df8a50e039e5c12976
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../va/vapoursynth-knlmeanscl/package.nix     | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix

diff --git a/pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix b/pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix
new file mode 100644
index 000000000000..19da73911c04
--- /dev/null
+++ b/pkgs/by-name/va/vapoursynth-knlmeanscl/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  boost,
+  vapoursynth,
+  opencl-headers,
+  ocl-icd,
+}:
+
+stdenv.mkDerivation {
+  pname = "vapoursynth-knlmeanscl";
+  version = "unstable-2023-06-05";
+
+  src = fetchFromGitHub {
+    owner = "Khanattila";
+    repo = "KNLMeansCL";
+    rev = "ca424fa91d1e16ec011f7db9c3ba0d1e76ed7850";
+    hash = "sha256-co8Jaup3bvvJaKw830CqCkAKHRsT5rx/xAYMbGhrMRk=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    boost
+    vapoursynth
+    ocl-icd
+    opencl-headers
+  ];
+
+  postPatch = ''
+    rm -rf KNLMeansCL/{avi,vapour}synth
+    sed -E -i '/NLMAvisynth\.(h|cpp)/d' meson.build
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: knlmeanscl";
+    homepage = "https://github.com/Khanattila/KNLMeansCL";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+}
