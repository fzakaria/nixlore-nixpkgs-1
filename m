From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openseeface: init at 1.20.4-unstable-2024-09-21
Date: Sat, 17 Feb 2024 21:29:56 +0000
Message-ID: <289617.patch.9477947a1a79@nixpkgs.nixlore.dev>
In-Reply-To: <289617@nixpkgs.nixlore.dev>
References: <289617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289617/commits/9477947a1a79967ffb6ac2e0d39b75185cf0c389
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openseeface/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/op/openseeface/package.nix

diff --git a/pkgs/by-name/op/openseeface/package.nix b/pkgs/by-name/op/openseeface/package.nix
new file mode 100644
index 000000000000..e2cef476ed41
--- /dev/null
+++ b/pkgs/by-name/op/openseeface/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  python3,
+  fetchFromGitHub,
+  makeWrapper,
+  enableVisualization ? false,
+}:
+
+let
+  python = python3.withPackages (
+    ps: with ps; [
+      (opencv4.override { enableGtk3 = enableVisualization; })
+      onnxruntime
+      pillow
+      numpy
+    ]
+  );
+in
+stdenvNoCC.mkDerivation {
+  pname = "openseeface";
+  version = "1.20.4-unstable-2024-09-21";
+
+  src = fetchFromGitHub {
+    owner = "emilianavt";
+    repo = "OpenSeeFace";
+    rev = "e6e24efd2038ab778ac094bab21c2c18a7efbeb2";
+    hash = "sha256-pSZXD6UiKPd8sTagdA/I6bI8nWdF1c6SX2Bho+X7pX8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/openseeface
+    cp -r *.py models $out/share/openseeface
+
+    makeWrapper ${python.interpreter} "$out/bin/facetracker" \
+        --add-flags "$out/share/openseeface/facetracker.py"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Robust realtime face and facial landmark tracking on CPU with Unity integration";
+    homepage = "https://github.com/emilianavt/OpenSeeFace";
+    license = lib.licenses.bsd2;
+    mainProgram = "facetracker";
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
