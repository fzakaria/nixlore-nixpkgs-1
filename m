From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] kroki: init at 0.23.0
Date: Tue, 14 Nov 2023 17:58:34 +0000
Message-ID: <267498.patch.73a355612ef4@nixpkgs.nixlore.dev>
In-Reply-To: <267498@nixpkgs.nixlore.dev>
References: <267498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267498/commits/73a355612ef4850eee00d0dab821b2b55d6026fa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/kroki/package.nix | 58 +++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/kr/kroki/package.nix

diff --git a/pkgs/by-name/kr/kroki/package.nix b/pkgs/by-name/kr/kroki/package.nix
new file mode 100644
index 000000000000..bb4afa2bc370
--- /dev/null
+++ b/pkgs/by-name/kr/kroki/package.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenvNoCC
+, fetchurl
+, makeWrapper
+, jre
+, d2
+, ditaa
+, graphviz
+, pikchr
+, plantuml
+, svgbob
+, umlet
+}:
+
+let
+  version = "0.23.0";
+in
+stdenvNoCC.mkDerivation {
+  inherit version;
+  pname = "kroki";
+
+  src = fetchurl {
+    url = "https://github.com/yuzutech/kroki/releases/download/v${version}/kroki-standalone-server-v${version}.jar";
+    hash = "sha256-BmjQ9YBxQcLT8NN7HotRHhqWDH1l56ocwZa4r3zPlMg=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # Todo: add missing dependencies
+  # https://docs.kroki.io/kroki/setup/configuration/#_diagram_binary_paths
+  buildCommand = ''
+    install -Dm644 $src $out/lib/kroki.jar
+
+    mkdir -p $out/bin
+    makeWrapper ${lib.getExe jre} $out/bin/kroki \
+      --set KROKI_D2_BIN_PATH ${lib.getExe d2} \
+      --set KROKI_DITAA_BIN_PATH ${lib.getExe ditaa} \
+      --set KROKI_DOT_BIN_PATH ${lib.getBin graphviz}/bin/dot \
+      --set KROKI_PIKCHR_BIN_PATH ${lib.getExe pikchr} \
+      --set KROKI_PLANTUML_BIN_PATH ${lib.getExe plantuml} \
+      --set KROKI_SVGBOB_BIN_PATH ${lib.getExe svgbob} \
+      --set KROKI_UMLET_BIN_PATH ${lib.getExe umlet} \
+      --add-flags "-jar $out/lib/kroki.jar"
+
+    $out/bin/kroki -help
+  '';
+
+  meta = {
+    description = "Creates diagrams from textual descriptions";
+    homepage = "https://kroki.io/";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.unix;
+  };
+}
