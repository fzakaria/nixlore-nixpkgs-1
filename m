From: "I-Al-Istannen" <i-al-istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jreleaser-cli: init at 1.13.1
Date: Fri, 05 Apr 2024 19:45:28 +0000
Message-ID: <301914.patch.b450e893b883@nixpkgs.nixlore.dev>
In-Reply-To: <301914@nixpkgs.nixlore.dev>
References: <301914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301914/commits/b450e893b88375e1a348bf81e20097fae87065dc
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jr/jreleaser-cli/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/jr/jreleaser-cli/package.nix

diff --git a/pkgs/by-name/jr/jreleaser-cli/package.nix b/pkgs/by-name/jr/jreleaser-cli/package.nix
new file mode 100644
index 000000000000..21e2b99b7931
--- /dev/null
+++ b/pkgs/by-name/jr/jreleaser-cli/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  jre,
+}:
+stdenv.mkDerivation rec {
+  pname = "jreleaser-cli";
+  version = "1.13.1";
+
+  src = fetchurl {
+    url = "https://github.com/jreleaser/jreleaser/releases/download/v${version}/jreleaser-tool-provider-${version}.jar";
+    hash = "sha256-aqpyEbu+UY0jToP09Wt5X9dRFs85+4uGnHu0IgdK1aM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share/java/ $out/bin/
+    cp $src $out/share/java/${pname}.jar
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+      --add-flags "-jar $out/share/java/${pname}.jar"
+  '';
+
+  meta = {
+    homepage = "https://jreleaser.org/";
+    description = "Release projects quickly and easily";
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.i-al-istannen ];
+    mainProgram = "jreleaser-cli";
+  };
+}
