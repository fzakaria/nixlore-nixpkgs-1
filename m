From: "Dr. Void" <dr.void_industries@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Abnes-font: init 1.0.0
Date: Sat, 01 Mar 2025 22:25:26 +0000
Message-ID: <386241.patch.1a5bf33610b7@nixpkgs.nixlore.dev>
In-Reply-To: <386241@nixpkgs.nixlore.dev>
References: <386241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386241/commits/1a5bf33610b7f2f79f6d6441e279bd1ff28dc068
X-GitHub-Login: DrVoidest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/abnes-font/default.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/data/fonts/abnes-font/default.nix

diff --git a/pkgs/data/fonts/abnes-font/default.nix b/pkgs/data/fonts/abnes-font/default.nix
new file mode 100644
index 000000000000..8879605ed9be
--- /dev/null
+++ b/pkgs/data/fonts/abnes-font/default.nix
@@ -0,0 +1,37 @@
+{ 
+  stdenvNoCC,
+  fetchzip,
+  lib,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "abnes-font";
+  version = "1.0.0";
+  
+  src = fetchzip {
+    url = "https://fonts.resourceboy.com/file/rb-fonts/2024/08/58962/Abnes-Font.zip";
+    hash = "sha256-x/AhooCW0+JF66kNaY96iB3+HpAd+l6QJ3bDZxf1xXk=";
+    stripRoot = false;
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm644 $src/*.ttf -t $out/share/fonts/truetype
+    install -Dm644 $src/*.otf -t $out/share/fonts/opentype
+
+    cp -p $src/Misc/License.txt $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Abnes Font made by 177 Studio free only for indivduals";
+    homepage = "https://177studio.com/product/abnes-elegant-sans-serif-font/"; 
+    license = lib.licenses.unfreeRedistributable;
+    platforms = lib.platforms.all; 
+    maintainers = with lib.maintainers; [
+      DrVoidest
+    ];
+  };
+}
