From: "IceDBorn" <git.outsider841@simplelogin.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] falkor: init at 0.0.92
Date: Mon, 18 Nov 2024 16:46:27 +0000
Message-ID: <357021.patch.b5518622b6a4@nixpkgs.nixlore.dev>
In-Reply-To: <357021@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021/commits/b5518622b6a471ccb98547e4fe1ff7e85ee90709
X-GitHub-Login: IceDBorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/falkor/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/fa/falkor/package.nix

diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
new file mode 100644
index 000000000000..86f94d287f5f
--- /dev/null
+++ b/pkgs/by-name/fa/falkor/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  electron,
+  dpkg,
+  makeWrapper,
+  commandLineArgs ? "",
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "falkor";
+  version = "0.0.92";
+
+  src = fetchurl {
+    url = "https://github.com/Team-Falkor/falkor/releases/download/v${finalAttrs.version}/falkor.deb";
+    hash = "sha256-yDpYu2ehrRQuD29jcyTQla2R2IT1zfBDeWDDRnmqc8Y=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    dpkg
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    mv usr/share $out/share
+    mkdir -p $out/share/falkor
+    sed -i "s|Exec=.*|Exec=falkor|" $out/share/applications/*.desktop
+    mv opt/falkor/{resources,resources.pak,locales} $out/share/falkor
+
+    makeWrapper ${lib.getExe electron} $out/bin/falkor \
+      --argv0 "falkor" \
+      --add-flags "$out/share/falkor/resources/app.asar" \
+      --add-flags ${lib.escapeShellArg commandLineArgs}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Electron-based gaming hub";
+    homepage = "https://github.com/Team-Falkor/falkor";
+    license = with lib.licenses; [ mit ];
+    maintainers = with lib.maintainers; [ icedborn ];
+    platforms = [ "x86_64-linux" ];
+    hydraPlatforms = [ ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "falkor";
+  };
+})
