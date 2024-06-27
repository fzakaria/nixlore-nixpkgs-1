From: "yakampe" <yanis.kampe.cv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jshelter: init at 0.18
Date: Thu, 27 Jun 2024 14:55:00 +0000
Message-ID: <322934.patch.1f9dc38ca833@nixpkgs.nixlore.dev>
In-Reply-To: <322934@nixpkgs.nixlore.dev>
References: <322934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322934/commits/1f9dc38ca833f589184b113e12044df0084881a9
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: GetPsyched <priyanshu@getpsyched.dev>
---
 pkgs/by-name/js/jshelter/package.nix | 87 ++++++++++++++++++++++++++++
 pkgs/by-name/js/jshelter/wasm.nix    | 12 ++++
 2 files changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/js/jshelter/package.nix
 create mode 100644 pkgs/by-name/js/jshelter/wasm.nix

diff --git a/pkgs/by-name/js/jshelter/package.nix b/pkgs/by-name/js/jshelter/package.nix
new file mode 100644
index 000000000000..dfd4d305fb05
--- /dev/null
+++ b/pkgs/by-name/js/jshelter/package.nix
@@ -0,0 +1,87 @@
+{ callPackage
+, lib
+, fetchurl
+, fetchgit
+, stdenv
+
+  # dependencies
+, doxygen
+, freefont_ttf
+, graphviz
+, makeFontsConf
+, nodejs
+, zip
+}:
+
+let
+  version = "0.18";
+
+  ipv4csv = fetchurl {
+    url = "https://www.iana.org/assignments/locally-served-dns-zones/ipv4.csv";
+    hash = "sha256-NYsxbG0WecF0+BO7hFlgmAACtDfL8P5PB556Z8iarms=";
+  };
+  ipv6csv = fetchurl {
+    url = "https://www.iana.org/assignments/locally-served-dns-zones/ipv6.csv";
+    hash = "sha256-9ImunHzGKDZACTknDe86EwUHZv2DS1g9U+ofDC3Pa20=";
+  };
+
+  src = fetchgit {
+    url = "https://pagure.io/JShelter/webextension.git";
+    rev = version;
+    hash = "sha256-Dw+pI6tn76pYLljbHhW2Xx6rhClYlZlX9MBF4OM24SU=";
+  };
+
+  jshelter-wasm = callPackage ./wasm.nix { inherit version src; };
+in
+stdenv.mkDerivation {
+  pname = "jshelter";
+  inherit version src;
+
+  nativeBuildInputs = [ doxygen graphviz nodejs zip jshelter-wasm ];
+
+  # Fontconfig error: Cannot load default config file
+  FONTCONFIG_FILE = makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  };
+
+  # we get submodules and CSV using FOD
+  postPatch = ''
+    patchShebangs fix_manifest.sh generate_fpd.sh nscl/include.sh
+    substituteInPlace Makefile \
+      --replace '$(COMMON_FILES) get_csv submodules' '$(COMMON_FILES)'
+
+    substituteInPlace Makefile \
+      --replace 'wasm: wasm/build/debug.wasm wasm/build/release.wasm' 'wasm:' \
+      --replace 'cp wasm/build/release.wasm' 'cp ${jshelter-wasm}/lib/node_modules/wasm_farble/build/release.wasm' \
+      --replace 'cp wasm/build/debug.wasm' 'cp ${jshelter-wasm}/lib/node_modules/wasm_farble/build/debug.wasm'
+  '';
+
+  preBuild = ''
+    cp ${ipv4csv} common/ipv4.dat
+    cp ${ipv6csv} common/ipv6.dat
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/jshelter
+    cp jshelter_{chrome,firefox}.zip $out/share/jshelter/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "An anti-malware Web browser extension to mitigate potential threats from JavaScript, including fingerprinting, tracking, and data collection";
+    homepage = "https://jshelter.org";
+    license = with lib.licenses; [
+      cc0
+      cc-by-40
+      fdl13Plus
+      gpl3Plus
+      mit
+      mpl20
+    ]; # + CC-BY-ND-4.0
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ getpsyched ];
+  };
+}
diff --git a/pkgs/by-name/js/jshelter/wasm.nix b/pkgs/by-name/js/jshelter/wasm.nix
new file mode 100644
index 000000000000..14bb2ba0477e
--- /dev/null
+++ b/pkgs/by-name/js/jshelter/wasm.nix
@@ -0,0 +1,12 @@
+{ buildNpmPackage
+, version
+, src
+}:
+buildNpmPackage {
+  pname = "jshelter-wasm";
+  inherit version src;
+
+  sourceRoot = "${src.name}/wasm";
+
+  npmDepsHash = "sha256-pmY3tUBz+I6aa7fFpZy/TkXa2ApZdWT8sPMll1SMQv0=";
+}
