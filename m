From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postprocessd: init at 0.3.0
Date: Sun, 01 Sep 2024 12:36:18 +0000
Message-ID: <338795.patch.07c852011675@nixpkgs.nixlore.dev>
In-Reply-To: <338795@nixpkgs.nixlore.dev>
References: <338795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338795/commits/07c852011675db2cfb4a0a3591fca746ef4d3f1a
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postprocessd/package.nix | 53 ++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/po/postprocessd/package.nix

diff --git a/pkgs/by-name/po/postprocessd/package.nix b/pkgs/by-name/po/postprocessd/package.nix
new file mode 100644
index 000000000000..ef74fd7ad53b
--- /dev/null
+++ b/pkgs/by-name/po/postprocessd/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchFromSourcehut,
+  libexif,
+  libraw,
+  meson,
+  ninja,
+  opencv4,
+  pkg-config,
+  scdoc,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "postprocessd";
+  version = "0.3.0";
+
+  src = fetchFromSourcehut {
+    owner = "~martijnbraam";
+    repo = "postprocessd";
+    rev = finalAttrs.version;
+    hash = "sha256-xqEjjAv27TUrEU/5j8Um7fTFjmIYZovyJCccbtHPuGo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+  ];
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libexif
+    libraw
+    opencv4
+  ];
+
+  strictDeps = true;
+
+  meta = {
+    description = "Queueing megapixels post-processor";
+    homepage = "https://git.sr.ht/~martijnbraam/postprocessd";
+    changelog = "https://git.sr.ht/~martijnbraam/postprocessd/refs/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ Luflosi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "postprocess-single";
+  };
+})
