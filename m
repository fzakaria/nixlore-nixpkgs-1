From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixelitor: init at 4.3.1
Date: Mon, 07 Oct 2024 18:17:02 +0000
Message-ID: <347147.patch.dde17d54a7da@nixpkgs.nixlore.dev>
In-Reply-To: <347147@nixpkgs.nixlore.dev>
References: <347147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347147/commits/dde17d54a7da5b041d2eab3bca7d607eceb123ad
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixelitor/package.nix | 51 +++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixelitor/package.nix

diff --git a/pkgs/by-name/pi/pixelitor/package.nix b/pkgs/by-name/pi/pixelitor/package.nix
new file mode 100644
index 000000000000..0d0ddcbfc0bf
--- /dev/null
+++ b/pkgs/by-name/pi/pixelitor/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  imagemagick,
+  jre,
+  makeWrapper,
+  maven,
+}:
+
+maven.buildMavenPackage rec {
+  pname = "pixelitor";
+  version = "4.3.1";
+
+  src = fetchFromGitHub {
+    owner = "lbalazscs";
+    repo = "Pixelitor";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-d8m22s9ynbApcKtZLFg6lef3AL+qFWp3+8fUhjoaIuo=";
+  };
+
+  mvnHash = "sha256-TVlh7iKIYMu+fM6vcmFeBMRicDVZmgopSWsFk0Y4Pjw=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  strictDeps = true;
+
+  doCheck = false;
+
+  installPhase = ''
+    find . -name '*.jar'
+    mkdir -p $out/bin $out/share/pixelitor
+    install -Dm644 ./target/Pixelitor-${version}.jar $out/share/pixelitor/pixelitor.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/pixelitor \
+      --add-flags "-jar $out/share/pixelitor/pixelitor.jar" \
+      --prefix PATH : '${lib.makeBinPath [ imagemagick ]}'
+  '';
+
+  meta = {
+    description = "Image editor with a special emphasis on non-destructive editing";
+    homepage = "https://pixelitor.sourceforge.io/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fgaz ];
+    mainProgram = "pixelitor";
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryBytecode
+    ];
+  };
+}
