From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] league-mono: init at 2.300
Date: Wed, 18 Jun 2025 14:24:52 +0000
Message-ID: <417865.patch.32c195332c7c@nixpkgs.nixlore.dev>
In-Reply-To: <417865@nixpkgs.nixlore.dev>
References: <417865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417865/commits/32c195332c7c9da4033126e1b768f59a83ea65a6
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/league-mono/package.nix | 50 +++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/le/league-mono/package.nix

diff --git a/pkgs/by-name/le/league-mono/package.nix b/pkgs/by-name/le/league-mono/package.nix
new file mode 100644
index 000000000000..8eb34b8a399c
--- /dev/null
+++ b/pkgs/by-name/le/league-mono/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "league-mono";
+  version = "2.300";
+
+  src = fetchzip {
+    url = "https://github.com/theleagueof/league-mono/releases/download/${finalAttrs.version}/LeagueMono-${finalAttrs.version}.tar.xz";
+    hash = "sha256-b945/ej5jVzq5enyiCmgdtqB7CcfxBGR7NJFWlydK0c=";
+  };
+
+  outputs = [
+    "out"
+    "web"
+    "variable"
+    "variableweb"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -m444 -t $out/share/fonts/truetype $src/static/TTF/*.ttf
+    install -D -m444 -t $out/share/fonts/opentype $src/static/OTF/*.otf
+    install -D -m444 -t $web/share/fonts/webfont $src/static/WOFF2/*.woff2
+    install -D -m444 -t $variable/share/fonts/truetype $src/variable/TTF/*.ttf
+    install -D -m444 -t $variableweb/share/fonts/webfont $src/variable/WOFF2/*.woff2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "monospace/variable font fun";
+    longDescription = ''
+      Five weights of monospace fun. League Mono is a mashup of sorts, inspired
+      by some beautiful forms found in both Fira Mono, Libertinus Mono, and
+      Courier(?!). League Mono was created in glyphs using masters for the
+      UltraLight, Regular, and Bold weights, and interpolated instances for the
+      Light and SemiBold weights. This, unfortunately, is not supported by UFO
+      files, which is why there is a Glyphs source and source files for each
+      weight.
+    '';
+    homepage = "https://www.theleagueofmoveabletype.com/league-mono";
+    license = lib.licenses.ofl;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
