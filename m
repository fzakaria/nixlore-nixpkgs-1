From: "Max Haland" <max@haland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arftracksat: init at 1.0
Date: Mon, 12 Feb 2024 00:44:55 +0000
Message-ID: <288171.patch.15a3516073a9@nixpkgs.nixlore.dev>
In-Reply-To: <288171@nixpkgs.nixlore.dev>
References: <288171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288171/commits/15a3516073a98d7056c459ab8cf04451a7ee6943
X-GitHub-Login: mabster314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arftracksat/package.nix | 63 +++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/ar/arftracksat/package.nix

diff --git a/pkgs/by-name/ar/arftracksat/package.nix b/pkgs/by-name/ar/arftracksat/package.nix
new file mode 100644
index 000000000000..a389833b47e3
--- /dev/null
+++ b/pkgs/by-name/ar/arftracksat/package.nix
@@ -0,0 +1,63 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  pkgs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "arftracksat";
+  version = "1.0";
+  src = fetchFromGitHub {
+    owner = "arf20";
+    repo = "arftracksat";
+    rev = "69d3c3b21c5000aa308663bc51eae2dc81b6b885";
+    sha256 = "sha256-RKIT3WOqCHgeeW6gNZxe/JDTVMf5NZnl4QoQqLJUKUs=";
+  };
+
+  nativeBuildInputs = with pkgs; [
+    cmake
+    mesa
+    tree
+  ];
+
+  buildInputs = with pkgs; [
+    curl
+    curlpp
+    nlohmann_json
+    freeglut
+    libGL
+    mesa_glu
+    glm
+  ];
+
+  # Patch share location
+  patchPhase = ''
+    runHook prePatch
+
+    path=${placeholder "out"}
+    sed -i "s,/usr/local,$path," src/main.cpp
+    sed -i "s,/usr/local,$path," config.json
+
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m 0555 arftracksat $out/bin/arftracksat
+    install -D ../config.json $out/etc/arftracksat/config.json
+    install -d $out/share/arftracksat/
+    install -D ../assets/* $out/share/arftracksat/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Graphical satellite tracking software for Linux";
+    platforms = lib.platforms.linux;
+    homepage = "https://github.com/arf20/arftracksat";
+    license = lib.licenses.free; # See https://github.com/arf20/arftracksat/issues/40
+    maintainers = with lib.maintainers; [ mabster314 ];
+    mainProgram = "arftracksat";
+  };
+})
