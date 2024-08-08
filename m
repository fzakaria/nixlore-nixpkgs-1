From: "emily" <ek@kyouma.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] neo_f3kdb: init at 9
Date: Thu, 08 Aug 2024 22:34:42 +0000
Message-ID: <333321.patch.8ee98294a629@nixpkgs.nixlore.dev>
In-Reply-To: <333321@nixpkgs.nixlore.dev>
References: <333321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333321/commits/8ee98294a6299a41394c5b0d94476726125f74a5
X-GitHub-Login: snaakey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neo_f3kdb/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ne/neo_f3kdb/package.nix

diff --git a/pkgs/by-name/ne/neo_f3kdb/package.nix b/pkgs/by-name/ne/neo_f3kdb/package.nix
new file mode 100644
index 000000000000..a216c0f0a54a
--- /dev/null
+++ b/pkgs/by-name/ne/neo_f3kdb/package.nix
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
+  pname = "neo_f3kdb";
+  version = "9";
+
+  src = fetchFromGitHub {
+    owner = "HomeOfAviSynthPlusEvolution";
+    repo = "neo_f3kdb";
+    rev = "refs/tags/r${finalAttrs.version}";
+    hash = "sha256-MIvKjsemDeyv9qonuJbns0Dau8BjFQ1REppccs7s9JU=";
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
+    install -D -t "$out/lib/vapoursynth" libneo-f3kdb${hostPlatform.extensions.sharedLibrary}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plugin for VapourSynth: neo_f3kdb";
+    homepage = "https://github.com/HomeOfAviSynthPlusEvolution/neo_f3kdb";
+    license = with lib.licenses; [
+      gpl3Plus
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ snaki ];
+    platforms = lib.platforms.x86_64;
+  };
+})
