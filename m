From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zgrviewer: 0.9.0 -> 0.10.0
Date: Wed, 04 Jun 2025 22:08:00 +0000
Message-ID: <414075.patch.f819e2709af0@nixpkgs.nixlore.dev>
In-Reply-To: <414075@nixpkgs.nixlore.dev>
References: <414075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414075/commits/f819e2709af0bf7a6492850f1bc5e94c28ce2c92
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zg/zgrviewer/package.nix | 28 ++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/zg/zgrviewer/package.nix b/pkgs/by-name/zg/zgrviewer/package.nix
index 2acac587ebc5..5bb081c10636 100644
--- a/pkgs/by-name/zg/zgrviewer/package.nix
+++ b/pkgs/by-name/zg/zgrviewer/package.nix
@@ -6,27 +6,33 @@
   unzip,
   runtimeShell,
 }:
-stdenv.mkDerivation rec {
-  version = "0.9.0";
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "zgrviewer";
+  version = "0.10.0";
+
   src = fetchurl {
-    url = "mirror://sourceforge/zvtm/${pname}/${version}/${pname}-${version}.zip";
-    sha256 = "1yg2rck81sqqrgfi5kn6c1bz42dr7d0zqpcsdjhicssi1y159f23";
+    url = "mirror://sourceforge/zvtm/zgrviewer/${finalAttrs.version}/zgrviewer-${finalAttrs.version}.zip";
+    hash = "sha256-0CrioPNtpUa8uCZOXpe2q/QOo90kYO7mC2s9x3ymP7I=";
   };
+
   nativeBuildInputs = [ unzip ];
+
   buildInputs = [ jre ];
-  buildPhase = "";
-  installPhase = ''
-    mkdir -p "$out"/{bin,share/java/zvtm/plugins,share/doc/zvtm}
 
-    cp overview.html *.license.* "$out/share/doc/zvtm"
+  installPhase = ''
+    runHook preInstall
 
+    mkdir -p "$out"/{bin,share/java/zvtm/plugins,share/doc/zvtm}
+    cp *.license.* "$out/share/doc/zvtm"
     cp -r target/* "$out/share/java/zvtm/"
-
     echo '#!${runtimeShell}' > "$out/bin/zgrviewer"
-    echo "${jre}/bin/java -jar '$out/share/java/zvtm/zgrviewer-${version}.jar' \"\$@\"" >> "$out/bin/zgrviewer"
+    echo "${lib.getExe jre} -jar '$out/share/java/zvtm/zgrviewer-${finalAttrs.version}.jar' \"\$@\"" >> "$out/bin/zgrviewer"
     chmod a+x "$out/bin/zgrviewer"
+
+    runHook postInstall
   '';
+
   meta = {
     # Quicker to unpack locally than load Hydra
     hydraPlatforms = [ ];
@@ -37,4 +43,4 @@ stdenv.mkDerivation rec {
     platforms = with lib.platforms; unix;
     mainProgram = "zgrviewer";
   };
-}
+})
