From: "Ariel" <miragearhitect@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kotatsu-dl: init at v 0.5
Date: Tue, 21 Jan 2025 15:27:38 +0000
Message-ID: <375562.patch.72cbaa846d7a@nixpkgs.nixlore.dev>
In-Reply-To: <375562@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562/commits/72cbaa846d7a5017f7b393341610e77420eae5ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotatsu-dl/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ko/kotatsu-dl/package.nix

diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
new file mode 100644
index 000000000000..bd6792cd193d
--- /dev/null
+++ b/pkgs/by-name/ko/kotatsu-dl/package.nix
@@ -0,0 +1,41 @@
+{ pkgs }:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "kotatsu-dl";
+  version = "0.5";
+
+  src = pkgs.fetchurl {
+    url = "https://github.com/KotatsuApp/kotatsu-dl/releases/download/v${version}/kotatsu-dl.jar";
+    sha256 = "sha256-KwVm4+fe7wCP2J4ikOYyDRfXwyqi+ZfjDh0a5lmqFpA=";
+  };
+
+  # Skip the unpackPhase since it's just a JAR file, not an archive
+  phases = [ "installPhase" ];
+
+  # Java Runtime
+  buildInputs = [ pkgs.openjdk ];
+  propagatedBuildInputs = [ pkgs.openjdk ];
+
+  installPhase = ''
+    # Create directory for the binary
+    mkdir -p $out/bin
+    mkdir -p $out/share/java
+
+    # Copy the JAR file to the bin directory
+    cp $src $out/share/java/kotatsu-dl.jar
+
+    # Create an executable wrapper to run the JAR file
+    cat > $out/bin/kotatsu-dl <<EOF
+    #!/bin/sh
+    exec ${pkgs.openjdk}/bin/java -jar $out/share/java/kotatsu-dl.jar "\$@"
+    EOF
+
+    # Make the wrapper executable
+    chmod +x $out/bin/kotatsu-dl
+  '';
+
+  meta = with pkgs.lib; {
+    description = "Easy-to-use cli manga downloader with a 1k+ sources supported";
+    license = licenses.gpl3;
+  };
+}
