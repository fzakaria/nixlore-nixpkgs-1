From: "whipplash" <mattsnoopy2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sarasa-term-nerdfont: init at 1.1.0
Date: Sun, 06 Oct 2024 20:38:33 +0000
Message-ID: <346943.patch.31087f80fb7b@nixpkgs.nixlore.dev>
In-Reply-To: <346943@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943/commits/31087f80fb7becf83410b52aaedee26b5ae5611b
X-GitHub-Login: mkenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sa/sarasa-term-nerdfont/package.nix       | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/sa/sarasa-term-nerdfont/package.nix

diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
new file mode 100644
index 000000000000..5a350920a9c7
--- /dev/null
+++ b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
@@ -0,0 +1,38 @@
+{ lib, stdenvNoCC, fetchurl, unzip, }:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "sarasa-term-sc-nerd";
+  version = "v1.1.0";
+
+  src = fetchurl {
+    url = "https://github.com/laishulu/Sarasa-Term-SC-Nerd/releases/download/${version}/sarasa-term-sc-nerd.ttf.tar.gz";
+    hash = "sha256-ADS5KTYQMTELd8MjAE+ugEwC5Gr8qDpN5kPirvgogAc=";
+  };
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [ unzip ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Font based on Sarasa Term SC font.";
+    longDescription = "Sarasa Term SC Nerd font is based on Sarasa Term SC font. Nerd fonts 
+    patch program is modified, Nerd fonts is merged into Sarasa Term SC by this program, 
+    and then some post-processing is done to form the final font. 
+
+    This font is especially suitable for Simplified Chinese users to use in terminal or code editor.";
+    homepage = "https://github.com/laishulu/Sarasa-Term-SC-Nerd";
+    license = licenses.ofl;
+    maintainers = with maintainers; [ mkenkel ];
+    platforms = platforms.all;
+  };
+}
+
