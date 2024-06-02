From: "~noodlez1232" <contact@nathanielbarragan.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polyglot: init at version 3.5.1
Date: Sun, 02 Jun 2024 00:23:54 +0000
Message-ID: <316541.patch.73acdf801667@nixpkgs.nixlore.dev>
In-Reply-To: <316541@nixpkgs.nixlore.dev>
References: <316541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316541/commits/73acdf801667ffd0083b87258446e931361091e8
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polyglot/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/po/polyglot/package.nix

diff --git a/pkgs/by-name/po/polyglot/package.nix b/pkgs/by-name/po/polyglot/package.nix
new file mode 100644
index 000000000000..a6105e3ac8dc
--- /dev/null
+++ b/pkgs/by-name/po/polyglot/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  jre,
+  makeWrapper,
+  maven,
+  libGL,
+  xdg-utils,
+  zip,
+  zlib,
+}:
+maven.buildMavenPackage rec {
+  pname = "polyglot";
+  version = "3.5.1";
+
+  src = fetchFromGitHub {
+    owner = "DraqueT";
+    repo = "PolyGlot";
+    rev = version;
+    hash = "sha256-E7wLhohOpWGzXe1zEO9a8aFIVT7/34Wr0dsRzpuf+eY=";
+  };
+
+  preBuild = ''
+    echo "${version}" > assets/assets/org/DarisaDesigns/version
+    cd docs
+    zip -r ../assets/assets/org/DarisaDesigns/readme *
+    cd ../packaging_files/example_lexicons
+    zip -r ../../assets/assets/org/DarisaDesigns/exlex *
+    cd ../..
+  '';
+
+  mvnHash = "sha256-T7es44oNI9EXnpJd/DvYTb4LaJvR3rIdlhD4s/+Bfks=";
+  mvnParameters = "-DskipTests";
+
+  nativeBuildInputs = [
+    makeWrapper
+    zip
+  ];
+  runtimeDeps = [
+    xdg-utils
+    zlib
+  ];
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/PolyGlotLinA
+    install -Dm644 --target-directory=$out/share/PolyGlotLinA target/PolyGlotLinA-${version}-jar-with-dependencies.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/PolyGlot \
+      --add-flags "-Djpackage.app-version=${version}" \
+      --add-flags "-jar $out/share/PolyGlotLinA/PolyGlotLinA-${version}-jar-with-dependencies.jar" \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Conlang construction toolkit";
+    homepage = "https://draquet.github.io/PolyGlot/readme.html";
+    changelog = "https://github.com/DraqueT/PolyGlot/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ noodlez1232 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "PolyGlot";
+  };
+}
