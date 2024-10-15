From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vt323: init at 2.0
Date: Tue, 15 Oct 2024 08:06:54 +0000
Message-ID: <348726.patch.47a747747bfc@nixpkgs.nixlore.dev>
In-Reply-To: <348726@nixpkgs.nixlore.dev>
References: <348726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348726/commits/47a747747bfc12f59bdc4c2615bea2387033fb7a
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vt323/package.nix | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/vt/vt323/package.nix

diff --git a/pkgs/by-name/vt/vt323/package.nix b/pkgs/by-name/vt/vt323/package.nix
new file mode 100644
index 000000000000..865b11b077ec
--- /dev/null
+++ b/pkgs/by-name/vt/vt323/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vt323";
+  version = "2.0";
+
+  src = fetchFromGitHub {
+    owner = "phoikoi";
+    repo = "VT323";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Abq0/hU/BXJMxQxzhZG1SEGIZYt+qofuXwy5/A9byQ8=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp fonts/ttf/VT323-Regular.ttf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    changelog = "https://github.com/phoikoi/VT323/releases/tag/v${finalAttrs.version}";
+    description = "Monospaced typeface designed to look like the VT320 text terminal glyphs";
+    homepage = "https://github.com/phoikoi/VT323";
+    license = with lib.licenses; [ ofl ];
+    maintainers = with lib.maintainers; [ marcel ];
+  };
+})
