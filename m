From: "Danila Danko" <br4ch1st0chr0n3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] structurizr-lite: init at v2024.03.03
Date: Mon, 22 Apr 2024 12:22:18 +0000
Message-ID: <305988.patch.e2092f9fafd8@nixpkgs.nixlore.dev>
In-Reply-To: <305988@nixpkgs.nixlore.dev>
References: <305988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305988/commits/e2092f9fafd86487bd19152bc734f5fa448c5aee
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/structurizr-lite/default.nix     | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/graphics/structurizr-lite/default.nix

diff --git a/pkgs/tools/graphics/structurizr-lite/default.nix b/pkgs/tools/graphics/structurizr-lite/default.nix
new file mode 100644
index 000000000000..ba9a36058549
--- /dev/null
+++ b/pkgs/tools/graphics/structurizr-lite/default.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, fetchurl
+, lib
+, makeWrapper
+, jre
+, graphviz
+}:
+stdenv.mkDerivation rec {
+  pname = "structurizr-lite";
+  version = "2024.03.03";
+
+  src = fetchurl {
+    url = "https://github.com/structurizr/lite/releases/download/v${version}/${pname}.war";
+    hash = "sha256-rLqMj+tYPxYE86Wp07w2/QTSTn2XrwGT73MKrGiHE+o=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+  
+    mkdir -p $out/bin
+
+    makeWrapper ${jre}/bin/java $out/bin/${pname} \
+        --prefix PATH : ${lib.makeBinPath [ graphviz ]} \
+        --add-flags "-Djdk.util.jar.enableMultiRelease=false" \
+        --add-flags "-jar $src"
+        
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Structurizr builds upon “diagrams as code”, allowing you to create multiple software architecture diagrams, in a variety of rendering tools, from a single model.";
+    homepage = "https://github.com/structurizr/lite";
+    license = licenses.mit;
+    maintainers = with maintainers; [ deemp ];
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c0846d71df7..62781d488958 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17640,6 +17640,8 @@ with pkgs;
 
   pypi-mirror = callPackage ../development/tools/pypi-mirror { };
 
+  structurizr-lite = callPackage ../tools/graphics/structurizr-lite { };
+
   svg2tikz = with python3.pkgs; toPythonApplication svg2tikz;
 
   svg2pdf = callPackage ../tools/graphics/svg2pdf { };
