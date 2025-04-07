From: =?utf-8?q?=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91=F0=90=91=A9?= =?utf-8?q?=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inter-alia: init at 0-unstable-2024-01-12
Date: Mon, 07 Apr 2025 06:54:11 +0000
Message-ID: <396746.patch.5bb820b071dc@nixpkgs.nixlore.dev>
In-Reply-To: <396746@nixpkgs.nixlore.dev>
References: <396746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396746/commits/5bb820b071dc4b42c402c371f156675756dcbeb0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are tags in the repo but it doesn’t seem to follow a conventional
scheme & is 2 years older than latest on-going commits
---
 pkgs/by-name/in/inter-alia/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/in/inter-alia/package.nix

diff --git a/pkgs/by-name/in/inter-alia/package.nix b/pkgs/by-name/in/inter-alia/package.nix
new file mode 100644
index 000000000000..820c1775ecea
--- /dev/null
+++ b/pkgs/by-name/in/inter-alia/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "inter-alia";
+  version = "0-unstable-2024-01-12";
+
+  src = fetchFromGitHub {
+    owner = "Shavian-info";
+    repo = "interalia";
+    rev = "5d182c4eb5511fec3879646c8b44c79ba338d53e";
+    hash = "sha256-q93cCrbKc72CH/2ybJPDY5wkUZvFyCKoyQe6WhL+kAU=";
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
+    install -D -m444 -t $out/share/fonts/opentype instance_otf/*.otf
+    install -D -m444 -t $out/share/fonts/truetype instance_ttf/*.ttf
+    install -D -m444 -t $web/share/fonts/webfont instance_woff2/*.woff2
+    install -D -m444 -t $variable/share/fonts/opentype variable_otf/*.otf
+    install -D -m444 -t $variable/share/fonts/truetype variable_ttf/*.ttf
+    install -D -m444 -t $variableweb/share/fonts/webfont variable_woff2/*.woff2
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://shavian.info/shavian_fonts/";
+    description = "Expansion of Inter typeface to support the Shavian alphabet, old-style figures, & refinements to IPA glyphs";
+    longDescription = ''
+          Inter Alia is an expanded version of Rasmus Andersson's beautiful open source sans serif typeface, Inter. Inter was specially designed for user interfaces with focus on high legibility of small-to-medium sized text on computer screens.
+
+      Inter Alia builds on the features of Inter to add:
+
+          support for the Shavian alphabet with a newly designed set of glyphs, including the letters missing from Unicode (through character variants accessed by inserting 'Variation Selector 1' (U+FE00) after 𐑒, 𐑜, 𐑢, 𐑤, 𐑻, and 𐑺)
+          support for old-style figures or numerals, also known as text figures, with both proportional and tabular spacing
+          refinements to International Phonetic Alphabet glyphs and other less common glyphs.
+    '';
+    license = lib.licenses.ofl;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+}
