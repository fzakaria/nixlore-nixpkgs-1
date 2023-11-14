From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tika-server-standard: init at 2.9.0
Date: Tue, 14 Nov 2023 10:15:01 +0000
Message-ID: <267418.patch.1b4707ecdc4a@nixpkgs.nixlore.dev>
In-Reply-To: <267418@nixpkgs.nixlore.dev>
References: <267418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267418/commits/1b4707ecdc4a14d325b697e4ea2371e7ad80e0f5
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ti/tika-server-standard/package.nix       | 44 +++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ti/tika-server-standard/package.nix

diff --git a/pkgs/by-name/ti/tika-server-standard/package.nix b/pkgs/by-name/ti/tika-server-standard/package.nix
new file mode 100644
index 000000000000..2a150e75168c
--- /dev/null
+++ b/pkgs/by-name/ti/tika-server-standard/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, stdenv
+, fetchurl
+, jre
+, makeWrapper
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tika-server-standard";
+  version = "2.9.0";
+
+  src = fetchurl {
+    url = "https://dlcdn.apache.org/tika/${version}/tika-server-standard-${version}.jar";
+    hash = "sha256-7BoXwaI9cstYX/OGT8h1gYLfbobmNkRt7QIgeEvPhes=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share}
+
+    cp ${src} "$out/share/tika-server-standard.jar"
+
+    makeWrapper ${jre}/bin/java $out/bin/tika-server-standard \
+      --add-flags "-jar $out/share/tika-server-standard.jar" \
+      --prefix PATH ":" ${ lib.makeBinPath [ jre ] }
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Detects and extracts metadata and text from over a thousand different file types";
+    homepage = "https://tika.apache.org/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ elohmeier ];
+    platforms = jre.meta.platforms;
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  };
+}
+
