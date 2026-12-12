From: "Callie Cameron" <callie@calliecameron.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] promptfont: init at 1.16
Date: Sat, 12 Dec 2026 11:47:21 +0000
Message-ID: <601281.patch.20b610235b6b@nixpkgs.nixlore.dev>
In-Reply-To: <601281@nixpkgs.nixlore.dev>
References: <601281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601281/commits/20b610235b6ba4656b08c529a2982c818ad54aa7
X-GitHub-Login: calliecameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212114721.v6ChuAXGB5JDQgSodv7-UrZU2PCQJovqXn2QaBr12AU@z>

---
 pkgs/by-name/pr/promptfont/package.nix | 69 ++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pr/promptfont/package.nix

diff --git a/pkgs/by-name/pr/promptfont/package.nix b/pkgs/by-name/pr/promptfont/package.nix
new file mode 100644
index 000000000000..c1f1dc23efba
--- /dev/null
+++ b/pkgs/by-name/pr/promptfont/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchzip,
+  installFonts,
+}:
+let
+  version = "1.16";
+in
+stdenvNoCC.mkDerivation {
+  pname = "promptfont";
+  version = version;
+
+  src = fetchzip {
+    url = "https://codeberg.org/shinmera/promptfont/releases/download/v${version}/promptfont.zip";
+    hash = "sha256-TsJRKQ9Erg4pnKxlsRAr5a4ORPJr/CcKI76Dy4ZNVYw=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ installFonts ];
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m444 -Dt $out/share/doc/promptfont \
+        README.md \
+        directory.html \
+        editor.js \
+        index.css \
+        index.html \
+        index.js \
+        preview.png
+
+    install -m444 -Dt $out/share/promptfont \
+        glyphs.json \
+        promptfont.cs \
+        promptfont.css \
+        promptfont.gd \
+        promptfont.gml \
+        promptfont.lisp \
+        promptfont.lua \
+        promptfont.py \
+        promptfont.rs \
+        promptfont.txt \
+        tags.txt
+
+    install -m444 -Dt $out/include *.h
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Font for button prompts and glyphs in games and game-related applications";
+    longDescription = ''
+      This is a font designed for user interfaces and button prompts in games. It includes the
+      base alphabet, icons for keys, gamepad buttons, devices, and a wide variety of general
+      user interface icons like stats, actions, items, attributes, and more.
+    '';
+    homepage = "https://shinmera.com/docs/promptfont/";
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ calliecameron ];
+  };
+}
