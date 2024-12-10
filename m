From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spamton-shimeji: init at 1.05-unstable-2022-10-21
Date: Tue, 10 Dec 2024 09:44:50 +0000
Message-ID: <363859.patch.eb0a1b9c5b0c@nixpkgs.nixlore.dev>
In-Reply-To: <363859@nixpkgs.nixlore.dev>
References: <363859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363859/commits/eb0a1b9c5b0c3578507a86d3d0e0dc8d2862d206
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spamton-shimeji/package.nix | 82 +++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/sp/spamton-shimeji/package.nix

diff --git a/pkgs/by-name/sp/spamton-shimeji/package.nix b/pkgs/by-name/sp/spamton-shimeji/package.nix
new file mode 100644
index 000000000000..fce37fdb548f
--- /dev/null
+++ b/pkgs/by-name/sp/spamton-shimeji/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+
+  ant,
+  jdk8,
+  stripJavaArchivesHook,
+  makeBinaryWrapper,
+
+  jna,
+  xorg,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spamton-shimeji";
+  version = "1.05-unstable-2022-10-21";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "thatonecalculator";
+    repo = "spamton-linux-shimeji";
+    rev = "d967d78e13e12e2bf59f20c1a66c7f64d8d9310e";
+    hash = "sha256-PNQZE4/RJ6C6qhAabMrbqEsYri0+GzbcwepCC6hMf1c=";
+  };
+
+  nativeBuildInputs = [
+    ant
+    jdk8
+    stripJavaArchivesHook
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    jna
+  ];
+
+  postPatch = ''
+    # No spaces in command line arguments
+    substituteInPlace build.xml \
+      --replace-fail "lines, vars, source" "lines,vars,source"
+
+    # Long deprecated since JNA 3.2, removed since 4.x
+    substituteInPlace src_x11/com/group_finity/mascot/x11/X11TranslucentWindow.java \
+      --replace-fail "getSize()" "size()"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    ant
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D Shimeji.jar -t $out/share/java
+    cp -r conf img $out/share/java
+    install -D desktop/Spamton.desktop -t $out/share/applications
+    install -D desktop/spamton.png -t $out/share/icons/hicolor/128x128/apps
+
+    makeWrapper ${lib.getExe jdk8} $out/bin/spamton \
+      --add-flags "-cp $out/share/java/Shimeji.jar:$CLASSPATH com.group_finity.mascot.Main" \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          xorg.libX11
+          xorg.libXrender
+        ]
+      }
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Desktop mascot program";
+    homepage = "https://codeberg.org/thatonecalculator/spamton-linux-shimeji";
+    # Custom free license; see https://codeberg.org/thatonecalculator/spamton-linux-shimeji/src/branch/master/LICENSE
+    license = with lib.licenses; [ free ];
+    platforms = lib.intersectLists lib.platforms.linux jdk8.meta.platforms;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "spamton";
+  };
+})
