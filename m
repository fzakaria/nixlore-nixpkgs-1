From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gol: init at 0.1.9
Date: Wed, 24 Jan 2024 16:30:56 +0000
Message-ID: <283537.patch.7f14f87b5638@nixpkgs.nixlore.dev>
In-Reply-To: <283537@nixpkgs.nixlore.dev>
References: <283537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283537/commits/7f14f87b56385ea93cd7587fb6ffc3832500ee87
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moved to by-name directory
---
 pkgs/by-name/go/gol/package.nix | 44 +++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/go/gol/package.nix

diff --git a/pkgs/by-name/go/gol/package.nix b/pkgs/by-name/go/gol/package.nix
new file mode 100644
index 000000000000..55ebc7b4ffea
--- /dev/null
+++ b/pkgs/by-name/go/gol/package.nix
@@ -0,0 +1,44 @@
+{ lib, maven, fetchFromGitHub, makeWrapper, jre }:
+
+maven.buildMavenPackage rec {
+  pname = "gol";
+  version = "0.1.9";
+
+  src = fetchFromGitHub {
+    owner = "clarisma";
+    repo = "gol-tool";
+    rev = version;
+    hash = "sha256-UeuLXYGTmoAlrDm8c/Ibgi2q7G5MZJV3gGS+o5W3iOI=";
+  };
+
+  mvnHash = "sha256-GWGhx0pbojQhYshmrJ2sXMJJt4mhd3XBwAfzy9dCSMs=";
+  mvnParameters = "compile assembly:single -Dmaven.test.skip=true";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,lib}
+    cp /build/source/target/gol-tool-${version}-jar-with-dependencies.jar $out/lib/gol-tool.jar
+
+    makeWrapper ${jre}/bin/java $out/bin/gol \
+      --add-flags "-cp $out/lib/gol-tool.jar" \
+      --add-flags "com.geodesk.gol.GolTool"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Command-line utility for creating and managing Geographic Object Libraries";
+    longDescription = ''
+      Use the GOL command-line utility to:
+      - build and maintain Geographic Object Libraries (GeoDesk's compact database format for OpenStreetMap features)
+      - perform GOQL queries and export the results in a variety of formats.
+    '';
+    homepage = "https://docs.geodesk.com/gol";
+    license = licenses.agpl3;
+    maintainers = [ maintainers.starsep ];
+    platforms = platforms.all;
+  };
+}
