From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osm2world: init at unstable-2024-02-25
Date: Sun, 07 Apr 2024 09:55:13 +0000
Message-ID: <302303.patch.ebe36620c624@nixpkgs.nixlore.dev>
In-Reply-To: <302303@nixpkgs.nixlore.dev>
References: <302303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302303/commits/ebe36620c62496ca7a5ffd1c9ef0a87a1f978241
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osm2world/package.nix | 63 +++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/os/osm2world/package.nix

diff --git a/pkgs/by-name/os/osm2world/package.nix b/pkgs/by-name/os/osm2world/package.nix
new file mode 100644
index 000000000000..e504ccee8cc4
--- /dev/null
+++ b/pkgs/by-name/os/osm2world/package.nix
@@ -0,0 +1,63 @@
+{ stdenv, lib, maven, fetchFromGitHub, makeWrapper
+, jogl, libXxf86vm, libGL, jre, jdk17 }:
+
+let
+  mavenJdk17 = maven.override {
+    jdk = jdk17;
+  };
+in mavenJdk17.buildMavenPackage {
+  pname = "osm2world";
+  version = "unstable-2024-02-25";
+
+  src = fetchFromGitHub {
+    owner = "tordanik";
+    repo = "OSM2World";
+    rev = "dda165854fb0b5b8c1116afed12703c4ee7f3fdb";
+    hash = "sha256-4mwoM3jCwkzlTkvAVJuIAsWgPGBWH25jmFz27oFl/E4=";
+  };
+
+  mvnHash = "sha256-caFigTHVMQ/ypKR+0F56gRr+6zOzDCE1loyFpqNBWgw=";
+  mvnParameters = "-Dtest=!OverpassReaderTest"; # the test requires Internet connectivity
+
+  buildInputs = lib.optionals stdenv.isLinux [ libXxf86vm ];
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/osm2world-*.jar -t $out/share/osm2world
+    install -Dm755 target/lib/* -t $out/share/osm2world/lib
+  '' + lib.optionalString stdenv.isLinux ''
+    # use self-compiled JOGL to avoid patchelf'ing .so inside jars
+    rm $out/share/osm2world/lib/{jogl,gluegen,nativewindow}*.jar
+    install -Dm755 ${jogl}/share/java/* -t $out/share/osm2world/lib/
+
+    mv $out/share/osm2world/lib/jogl-all.jar $out/share/osm2world/lib/jogl-all-v2.4.0-rc-20210111.jar
+    mv $out/share/osm2world/lib/jogl-all-natives-linux-amd64.jar $out/share/osm2world/lib/jogl-all-natives-linux-amd64-v2.4.0-rc-20210111.jar
+
+    mv $out/share/osm2world/lib/gluegen-rt.jar $out/share/osm2world/lib/gluegen-rt-v2.4.0-rc-20210111.jar
+    mv $out/share/osm2world/lib/gluegen-rt-natives-linux-amd64.jar $out/share/osm2world/lib/gluegen-rt-natives-linux-amd64-v2.4.0-rc-20210111.jar
+  '' + ''
+    makeWrapper ${lib.getExe jre} $out/bin/osm2world \
+      --add-flags "-Djava.library.path=$out/share/osm2world/lib" \
+      ${lib.optionalString stdenv.isLinux "--prefix LD_LIBRARY_PATH : \"${lib.makeLibraryPath [ libGL ]}\""} \
+      --add-flags "-Xmx2G --add-exports java.base/java.lang=ALL-UNNAMED --add-exports java.desktop/sun.awt=ALL-UNNAMED --add-exports java.desktop/sun.java2d=ALL-UNNAMED" \
+      --add-flags "-jar $out/share/osm2world/osm2world-0.4.0-SNAPSHOT.jar"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "OSM2World is a converter that creates three-dimensional models of the world from OpenStreetMap data.";
+    homepage = "https://osm2world.org/";
+    changelog = "https://raw.githubusercontent.com/tordanik/OSM2World/master/doc/changes.txt";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ eliandoran ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    sourceProvenance = with sourceTypes; [
+      fromSource
+      binaryBytecode  # dependencies
+    ];
+    mainProgram = "osm2world";
+  };
+}
