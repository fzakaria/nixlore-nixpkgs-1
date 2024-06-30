From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opendataeditor: init at 1.0.0
Date: Sun, 30 Jun 2024 12:29:34 +0000
Message-ID: <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
In-Reply-To: <323575@nixpkgs.nixlore.dev>
References: <323575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323575/commits/da8be055908978ee74cad5ed5ff806e6e48a0bd5
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-data-editor/package.nix | 72 ++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/op/open-data-editor/package.nix

diff --git a/pkgs/by-name/op/open-data-editor/package.nix b/pkgs/by-name/op/open-data-editor/package.nix
new file mode 100644
index 000000000000..92fa5d77b34f
--- /dev/null
+++ b/pkgs/by-name/op/open-data-editor/package.nix
@@ -0,0 +1,72 @@
+{ lib
+, stdenv
+, appimageTools
+, fetchurl
+, makeWrapper
+, pkgs
+}:
+let
+  pname = "opendataeditor";
+  version = "1.0.0";
+
+  src = fetchurl {
+    x86_64-darwin = {
+      url = "https://github.com/okfn/${pname}/releases/download/v${version}/${pname}-mac-${version}.dmg";
+      hash = "sha256-39HzXe7+BKkaP0/x+H4FlolQuy0bkqtLLpTbd7n2TkY=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/okfn/${pname}/releases/download/v${version}/${pname}-linux-${version}.AppImage";
+      hash = "sha256-WTS2dX7j3ovfayu/iBbi5YfLKtLVhK3fFTqqTqQQemk=";
+    };
+  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  meta = with lib; {
+    homepage = "https://opendataeditor.okfn.org/";
+    description = "No-code application to explore and publish all kinds of data";
+    longDescription = ''
+      No-code application to explore and publish all kinds of data: datasets, tables, charts, maps, stories, and more.
+      Forever free and open source project powered by open standards and generative AI.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ ByteSudoer ];
+    platforms = [ "x86_64-darwin" "x86_64-linux" ];
+    mainProgram = "opendataeditor";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+  };
+in
+
+if stdenv.isDarwin then
+  stdenv.mkDerivation
+  {
+    inherit pname version src meta;
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = with pkgs; [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      mv Open\ Data\ Editor.app $out/Applications/
+
+      runHook postInstall
+    '';
+  }
+else
+  appimageTools.wrapType2 {
+    inherit pname version src meta;
+
+    extraPkgs = pkgs: [ pkgs.libxcrypt-legacy ];
+
+    extraInstallCommands = ''
+      mkdir -p $out/share/${pname}
+
+      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
+      cp -a ${appimageContents}/usr/share/icons $out/share/
+      install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications
+    '';
+
+  }
