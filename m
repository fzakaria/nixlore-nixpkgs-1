From: "DataHearth" <dev@antoine-langlois.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-butler: init at 0.11.7
Date: Mon, 13 May 2024 13:19:45 +0000
Message-ID: <311361.patch.f19fc0788623@nixpkgs.nixlore.dev>
In-Reply-To: <311361@nixpkgs.nixlore.dev>
References: <311361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311361/commits/f19fc0788623438082ef9004c4ff3d8b073901db
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-butler/package.nix | 78 ++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-butler/package.nix

diff --git a/pkgs/by-name/gi/git-butler/package.nix b/pkgs/by-name/gi/git-butler/package.nix
new file mode 100644
index 000000000000..19649388ea7f
--- /dev/null
+++ b/pkgs/by-name/gi/git-butler/package.nix
@@ -0,0 +1,78 @@
+{ lib, stdenv, fetchurl, fetchzip, appimageTools, undmg }:
+let
+  pname = "git-butler";
+  version = "0.11.7";
+
+  build_version = "889";
+
+  src = {
+    x86_64-darwin = fetchurl {
+      urls = let
+        base_url =
+          "https://releases.gitbutler.com/releases/release/${version}-${build_version}/macos/x86_64/GitButler_${version}_x64.dmg";
+      in [ base_url "https://web.archive.org/web/20240522095316/${base_url}" ];
+      hash = "sha256-5mpcrwZ+BogmbEE/jAlOFvo5KA58IGV/peQFxveY9o8=";
+    };
+    aarch64-darwin = fetchurl {
+      urls = let
+        base_url =
+          "https://releases.gitbutler.com/releases/release/${version}-${build_version}/macos/aarch64/GitButler_${version}_aarch64.dmg";
+      in [ base_url "https://web.archive.org/web/20240522102156/${base_url}" ];
+      hash = "sha256-uej3EEbG21EKdjRHJE9cgvRrU3dZclf9KQt7L6Ggz0U=";
+    };
+    x86_64-linux = fetchzip {
+      urls = let
+        base_url =
+          "https://releases.gitbutler.com/releases/release/${version}-${build_version}/linux/x86_64/git-butler_${version}_amd64.AppImage.tar.gz";
+      in [ base_url "https://web.archive.org/web/20240522102215/${base_url}" ];
+      hash = "sha256-XuqyhaE1gi04m7F1V/Ca82aUpL8H8H6fnnPTiEX9oBY=";
+    };
+  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}");
+
+  meta = {
+    description =
+      "A Git client for simultaneous branches on top of your existing workflow.";
+    mainProgram = "git-butler";
+    homepage = "https://gitbutler.com/";
+    changelog =
+      "https://discord.com/channels/1060193121130000425/1183737922785116161";
+    platforms = [ "aarch64-darwin" "x86_64-darwin" "x86_64-linux" ];
+    license = lib.licenses.fsl11Mit;
+    maintainers = with lib.maintainers; [ DataHearth ];
+  };
+in if stdenv.isDarwin then
+  stdenv.mkDerivation {
+    inherit pname version src meta;
+
+    sourceRoot = ".";
+
+    nativeBuildInputs = [ undmg ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p "$out/Applications"
+      mv Gitbutler.app $out/Applications/
+
+      runHook postInstall
+    '';
+  }
+else
+  let appImageFile = "${src}/git-butler_${version}_amd64.AppImage";
+  in appimageTools.wrapType2 {
+    inherit pname version meta;
+    src = appImageFile;
+
+    extraPkgs = pkgs: appimageTools.defaultFhsEnvArgs.multiPkgs pkgs;
+
+    extraInstallCommands = let
+      appimageContents = appimageTools.extractType2 {
+        inherit pname version;
+        src = appImageFile;
+      };
+    in ''
+      # Install .desktop files
+      install -Dm444 ${appimageContents}/git-butler.desktop -t $out/share/applications
+      install -Dm444 ${appimageContents}/git-butler.png -t $out/share/pixmaps
+    '';
+  }
