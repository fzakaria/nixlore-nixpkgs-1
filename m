From: "Hubert Jasudowicz" <hubert.jasudowicz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexbv-free: init at 5.0687
Date: Wed, 02 Apr 2025 22:12:38 +0000
Message-ID: <395609.patch.45666a27c051@nixpkgs.nixlore.dev>
In-Reply-To: <395609@nixpkgs.nixlore.dev>
References: <395609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395609/commits/45666a27c05123b62221da26558a9e59aa607086
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexbv-free/package.nix | 53 +++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/fl/flexbv-free/package.nix

diff --git a/pkgs/by-name/fl/flexbv-free/package.nix b/pkgs/by-name/fl/flexbv-free/package.nix
new file mode 100644
index 000000000000..1a27bdd0e1e0
--- /dev/null
+++ b/pkgs/by-name/fl/flexbv-free/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenvNoCC,
+  wrapGAppsHook3,
+  fontconfig,
+  SDL2,
+  gtk3,
+  glib,
+  fetchurl,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "flexbv-free";
+  version = "5.0687";
+
+  src = fetchurl {
+    url = "https://pldaniels.com/flexbv5/free/FlexBVFree-${finalAttrs.version}-linux.tar.gz";
+    hash = "sha256-xwpRQiEvBl8RVJjgoPA93I6Fu3MDIslYAUiW3gNO5GM=";
+  };
+
+  nativeBuildInputs = [ wrapGAppsHook3 ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -m 755 flexbv $out/bin/
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          fontconfig
+          SDL2
+          gtk3
+          glib
+        ]
+      }
+      )
+  '';
+
+  meta = {
+    description = "Modern Boardview software for Win, macOS and Linux";
+    homepage = "https://pldaniels.com/flexbv5/";
+    license = lib.licenses.unfree;
+    mainProgram = "flexbv";
+    maintainers = with lib.maintainers; [ chivay ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
