From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] xpra-html5: init at 17
Date: Mon, 24 Mar 2025 02:39:13 +0000
Message-ID: <392598.patch.b69468b35b3a@nixpkgs.nixlore.dev>
In-Reply-To: <392598@nixpkgs.nixlore.dev>
References: <392598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392598/commits/b69468b35b3a38a1812538491f360226198b3feb
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/xp/xpra-html5/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/xp/xpra-html5/package.nix

diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
new file mode 100644
index 000000000000..d15c14e745eb
--- /dev/null
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  python3,
+  uglify-js,
+  gitUpdater,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  name = "xpra-html5";
+  version = "17";
+
+  src = fetchFromGitHub {
+    owner = "Xpra-org";
+    repo = "xpra-html5";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SwP7NazsiUyDD4LUziCwN0X9GTQVq0lYM2jXqNaXLEA=";
+  };
+
+  buildInputs = [
+    python3
+    uglify-js
+  ];
+
+  installPhase = "python $src/setup.py install $out /share/xpra/www /share/xpra/www";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    homepage = "https://xpra.org/";
+    downloadPage = "https://xpra.org/src/";
+    description = "HTML5 client for Xpra";
+    changelog = "https://github.com/Xpra-org/xpra-html5/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      catern
+      lucasew
+    ];
+  };
+})
