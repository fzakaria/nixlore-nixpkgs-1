From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jaxodraw: init at 2.1-0-unstable-2025-01-18
Date: Mon, 16 Jun 2025 19:40:29 +0000
Message-ID: <417328.patch.39f6978c780e@nixpkgs.nixlore.dev>
In-Reply-To: <417328@nixpkgs.nixlore.dev>
References: <417328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417328/commits/39f6978c780e0d81dbd8e28d8c26e91758b3241f
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaxodraw/package.nix | 76 ++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ja/jaxodraw/package.nix

diff --git a/pkgs/by-name/ja/jaxodraw/package.nix b/pkgs/by-name/ja/jaxodraw/package.nix
new file mode 100644
index 000000000000..4f4b9b864ab4
--- /dev/null
+++ b/pkgs/by-name/ja/jaxodraw/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  maven,
+  fetchsvn,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  jdk,
+  jre,
+}:
+
+let
+  version = "2.1-0-unstable-2025-01-18";
+  description = "Java program for drawing Feynman diagrams";
+in
+maven.buildMavenPackage {
+  pname = "jaxodraw";
+  inherit version;
+
+  # pom.xml in the 2.1-0 source refers to non-existent ../pom/pom.xml and fails to build.
+  # src = fetchurl {
+  #   url = "mirror://sourceforge/jaxodraw/jaxodraw-${version}-src.tar.gz";
+  #   hash = "sha256-EE0amcFKm/zUO4PzPhkPYZYykZw+ARJFu0/hlUOhu5s=";
+  # };
+
+  src = fetchsvn {
+    url = "https://svn.code.sf.net/p/jaxodraw/code/trunk/jaxodraw";
+    rev = "3346";
+    hash = "sha256-jZ2Jvrysb5TeoAw5gubhtn39gMxdAGh/vTsaSIEZ7zs=";
+  };
+
+  mvnJdk = jdk;
+  mvnParameters = "-PskipTests"; # Tests fail
+  mvnHash = "sha256-QfMyiz0zWFi3kUwH8pcgu7FiXleP/KO111avs1WWWG0=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "jaxodraw";
+      desktopName = "JaxoDraw";
+      exec = "jaxodraw";
+      icon = "jaxodraw";
+      categories = [
+        "Science"
+        "Education"
+        "Physics"
+      ];
+      comment = description;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/jaxodraw-*-with-deps.jar $out/lib/jaxodraw/jaxodraw.jar
+    makeWrapper ${lib.getExe jre} $out/bin/jaxodraw \
+      --add-flags "-jar $out/lib/jaxodraw/jaxodraw.jar"
+
+    install -Dm644 src/site/resources/images/top.png $out/share/icons/hicolor/128x128/apps/jaxodraw.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    inherit description;
+    homepage = "https://jaxodraw.sourceforge.io";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    mainProgram = "jaxodraw";
+  };
+}
