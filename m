From: "Petr Hodina" <petr.hodina@luxonis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] depthai-data: 0-unstable-2025-05-22
Date: Sat, 26 Apr 2025 13:10:37 +0000
Message-ID: <402019.patch.a4796c3d1278@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/a4796c3d127838d9d8c98e5ec3f1664a2be5eda5
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/depthai-data/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/de/depthai-data/package.nix

diff --git a/pkgs/by-name/de/depthai-data/package.nix b/pkgs/by-name/de/depthai-data/package.nix
new file mode 100644
index 000000000000..e0e01b64d14e
--- /dev/null
+++ b/pkgs/by-name/de/depthai-data/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "depthai-data";
+  # DepthAI v3.0.0-beta.1
+  version = "0-unstable-2025-05-22";
+
+  src = fetchFromGitHub {
+    owner = "phodina";
+    repo = "depthai-data";
+    rev = "3b7dc1d3ddde1961c5d47b5188993fc9b3860349";
+    hash = "sha256-wdgPziAilht/e3LEjSnYPwfbNgrG22fXdA0cQ6wl4zE=";
+  };
+
+  # No build phase needed, this is just data
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/share/resources
+    cp -r * $out/share/resources/
+    rm $out/share/resources/README.md
+  '';
+
+  meta = {
+    description = "DepthAI camera calibration and neural network data files";
+    homepage = "https://github.com/phodina/depthai-data";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ phodina ];
+  };
+})
