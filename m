From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] neo_dfttest: init at 8
Date: Thu, 08 Aug 2024 22:34:43 +0000
Message-ID: <333321.patch.835109d65b35@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/835109d65b350067e21f9f706a9764c34d09d8a3
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo_dfttest/package.nix | 60 +++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ne/neo_dfttest/package.nix

diff --git a/pkgs/by-name/ne/neo_dfttest/package.nix b/pkgs/by-name/ne/neo_dfttest/package.nix
new file mode 100644
index 000000000000..72896e355009
--- /dev/null
+++ b/pkgs/by-name/ne/neo_dfttest/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  hostPlatform,
+  cmake,
+  pkg-config,
+  vapoursynth,
+  tbb,
+  zimg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "neo_dfttest";
+  version = "8";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfAviSynthPlusEvolution";
+    repo = "neo_dfttest";
+    rev = "refs/tags/r${finalAttrs.version}";
+    hash = "sha256-qlgg57Ysr/iwZz6RjJcLEYN/eRaG/LB3dIExY9FyXls=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    vapoursynth
+    tbb
+    zimg
+  ];
+
+  cmakeFlags = [ (lib.cmakeFeature "VERSION" "r${finalAttrs.version}") ];
+
+  postPatch = ''
+    sed -E -i '/^find_package\(Git /,+2d' CMakeLists.txt
+    rm -rf include/vapoursynth
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t "$out/lib/vapoursynth" libneo-dfttest${hostPlatform.extensions.sharedLibrary}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: neo_dfttest";
+    homepage = "https://github.com/HomeOfAviSynthPlusEvolution/neo_dfttest";
+    license = with lib.licenses; [
+      gpl3Plus
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+})
