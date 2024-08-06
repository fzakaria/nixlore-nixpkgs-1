From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ezytdl: init at 3.0.0-dev.443
Date: Tue, 06 Aug 2024 09:28:14 +0000
Message-ID: <332675.patch.f1675d042767@nixpkgs.nixlore.dev>
In-Reply-To: <332675@nixpkgs.nixlore.dev>
References: <332675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332675/commits/f1675d0427674b474f63615a9af61ebeaea95b22
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/ezytdl/package.nix | 77 ++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/ez/ezytdl/package.nix

diff --git a/pkgs/by-name/ez/ezytdl/package.nix b/pkgs/by-name/ez/ezytdl/package.nix
new file mode 100644
index 000000000000..1c26f386752a
--- /dev/null
+++ b/pkgs/by-name/ez/ezytdl/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  undmg,
+  appimageTools,
+}:
+let
+  pname = "ezytdl";
+  version = "3.0.0-dev.443";
+  src =
+    fetchurl
+      {
+        x86_64-darwin = {
+          url = "https://github.com/sylviiu/ezytdl/releases/download/${version}/ezytdl-darwin.dmg";
+          hash = "sha256-LHKc5vX2A7TvKn0TxSfhN09my4LvQ3O0N9TaYrpb1Fg=";
+        };
+        x86_64-linux = {
+          url = "https://github.com/sylviiu/ezytdl/releases/download/${version}/ezytdl-linux.AppImage";
+          hash = "sha256-bLqAwaa6LOa4jtGr1PUqAlVz2cGOdRl3nMFz3SCtNXM=";
+        };
+      }
+      .${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
+
+  meta = {
+    description = "Advanced electron-based frontend for yt-dlp";
+    homepage = "https://github.com/sylviiu/ezytdl";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ ByteSudoer ];
+    mainProgram = "ezytdl";
+    platforms = [
+      "x86_64-darwin"
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+
+in
+if stdenv.isDarwin then
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    sourceRoot = ".";
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/Applications
+      mv *.app $out/Applications
+
+      runHook postInstall
+    '';
+  }
+else
+  appimageTools.wrapType2 {
+    inherit
+      pname
+      version
+      src
+      meta
+      ;
+
+    extraInstallCommands = ''
+      mkdir -p $out/share/{ezytdl,applications}
+      cp -a ${appimageContents}/{locales,resources} $out/share/ezytdl
+      cp -a ${appimageContents}/usr/share/icons $out/share
+      install -Dm 444 ${appimageContents}/ezytdl.desktop -t $out/share/applications/
+    '';
+  }
