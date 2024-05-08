From: "Augusto Melo" <4723788+augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] zap: changed to unix platform
Date: Wed, 08 May 2024 20:51:54 +0000
Message-ID: <310201.patch.8cc19f6586c9@nixpkgs.nixlore.dev>
In-Reply-To: <310201@nixpkgs.nixlore.dev>
References: <310201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310201/commits/8cc19f6586c9cebd7aa6329e6b54a861a140b17b
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/zap/default.nix | 103 +++++++++++++++++---------
 1 file changed, 68 insertions(+), 35 deletions(-)

diff --git a/pkgs/tools/networking/zap/default.nix b/pkgs/tools/networking/zap/default.nix
index e0ceade91f5a..8662a1a00be8 100644
--- a/pkgs/tools/networking/zap/default.nix
+++ b/pkgs/tools/networking/zap/default.nix
@@ -1,46 +1,79 @@
-{ lib, stdenv, fetchurl, jre, runtimeShell }:
+{ lib, stdenv, fetchurl, jre, undmg, runtimeShell }:
 
-stdenv.mkDerivation rec {
+let
   pname = "zap";
   version = "2.15.0";
-  src = fetchurl {
-    url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
-    sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
+  sources = {
+    linux = fetchurl {
+      url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_Linux.tar.gz";
+      sha256 = "sha256-ZBDhlrqrRYqSBOKar7V0X8oAOipsA4byxuXAS2diH6c=";
+    };
+    darwin-x86_64 = fetchurl {
+      url = "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}.dmg";
+      sha256 = "sha256-rgJUA+Rs3v/wE80MO4jY7cWhg6dtqmPLYsfGKQBTN6U=";
+    };
+    darwin-aarch64 = fetchurl {
+      url =
+        "https://github.com/zaproxy/zaproxy/releases/download/v${version}/ZAP_${version}_aarch64.dmg";
+      sha256 = "sha256-RCYlP0cCu9X7R3m89NYkkLLBDshRxOvJTO2PFW0uVQk=";
+    };
   };
 
-  buildInputs = [ jre ];
-
-  # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
-  version_tag = "20012000";
-
-  # Copying config and adding version tag before first use to avoid permission
-  # issues if zap tries to copy config on it's own.
-  installPhase = ''
-    mkdir -p "$out/bin" "$out/share"
-    cp -pR . "$out/share/${pname}/"
-
-    cat >> "$out/bin/${pname}" << EOF
-    #!${runtimeShell}
-    export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
-    export JAVA_HOME='${jre}'
-    if ! [ -f "\$HOME/.ZAP/config.xml" ];then
-      mkdir -p "\$HOME/.ZAP"
-      head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
-      echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
-      tail -n +3 $out/share/${pname}/xml/config.xml >> "\$HOME/.ZAP/config.xml"
-    fi
-    exec "$out/share/${pname}/zap.sh"  "\$@"
-    EOF
-
-    chmod u+x  "$out/bin/${pname}"
-  '';
-
   meta = with lib; {
     homepage = "https://www.zaproxy.org/";
-    description = "Java application for web penetration testing";
+    description = "An open-source web application security scanner";
     maintainers = with maintainers; [ mog rafael ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.asl20;
     mainProgram = "zap";
   };
-}
+
+  passthru = { inherit sources; };
+
+  darwin = stdenv.mkDerivation {
+    inherit pname version meta;
+
+    src = if stdenv.isAarch64 then sources.darwin-aarch64 else sources.darwin-x86_64;
+
+    nativeBuildInputs = [ undmg ];
+    sourceRoot = ".";
+
+    installPhase = ''
+      mkdir -p $out/Applications/
+      cp -a ZAP.app $out/Applications/
+    '';
+  };
+
+  linux = stdenv.mkDerivation rec {
+    inherit pname version meta;
+
+    src = sources.linux;
+
+    buildInputs = [ jre ];
+
+    # From https://github.com/zaproxy/zaproxy/blob/master/zap/src/main/java/org/parosproxy/paros/Constant.java
+    version_tag = "20012000";
+
+    # Copying config and adding version tag before first use to avoid permission
+    # issues if zap tries to copy config on it's own.
+    installPhase = ''
+      mkdir -p "$out/bin" "$out/share"
+      cp -pR . "$out/share/${pname}/"
+
+      cat >> "$out/bin/${pname}" << EOF
+      #!${runtimeShell}
+      export PATH="${lib.makeBinPath [ jre ]}:\$PATH"
+      export JAVA_HOME='${jre}'
+      if ! [ -f "\$HOME/.ZAP/config.xml" ];then
+        mkdir -p "\$HOME/.ZAP"
+        head -n 2 $out/share/${pname}/xml/config.xml > "\$HOME/.ZAP/config.xml"
+        echo "<version>${version_tag}</version>" >> "\$HOME/.ZAP/config.xml"
+        tail -n +3 $out/share/${pname}/xml/config.xml >> "\$HOME/.ZAP/config.xml"
+      fi
+      exec "$out/share/${pname}/zap.sh"  "\$@"
+      EOF
+
+      chmod u+x  "$out/bin/${pname}"
+    '';
+  };
+in if stdenv.isDarwin then darwin else linux
