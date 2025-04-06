From: "griffi-gh" <prasol258@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixieditor: init at 2.0.0.98-dev
Date: Sun, 06 Apr 2025 20:46:56 +0000
Message-ID: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
In-Reply-To: <396644@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644/commits/efdf5467e293b45a2fc8d34a6509e26dc1de83c4
X-GitHub-Login: griffi-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixieditor/package.nix | 99 ++++++++++++++++++++++++++
 1 file changed, 99 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixieditor/package.nix

diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
new file mode 100644
index 000000000000..3a0af6007c14
--- /dev/null
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  libgcc,
+  fontconfig,
+  lttng-ust_2_12,
+  icu,
+  xorg,
+  openssl,
+  vulkan-loader,
+  libGL,
+  makeWrapper,
+  nix-update-script,
+}:
+
+# TODO: build from source;
+# -nixpkgs seemingly does not support building .NET projects that use workloads
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "pixieditor";
+  version = "2.0.0.98-dev";
+
+  src = fetchurl {
+    url = "https://github.com/PixiEditor/PixiEditor-development-channel/releases/download/${finalAttrs.version}/PixiEditor-${lib.removeSuffix "-dev" finalAttrs.version}-amd64-linux.deb";
+    sha256 = "sha256-cJp31/u9MDZECoMRBoAya4e/OdV1JsfjLXw4hPvoqR0=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    libgcc.lib
+    fontconfig.lib
+    lttng-ust_2_12
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/bin"
+    mv ./usr/{lib,share} "$out"
+    makeWrapper $out/lib/pixieditor/PixiEditor $out/bin/pixieditor \
+      --prefix PATH : "$out/lib/pixieditor" \
+      --prefix LD_LIBRARY_PATH : "$out/lib/pixieditor" \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          finalAttrs.buildInputs
+          ++ [
+            vulkan-loader
+            libGL
+            xorg.libX11
+            xorg.libICE
+            xorg.libSM
+            xorg.libXi
+            xorg.libXcursor
+            xorg.libXext
+            xorg.libXrandr
+            openssl
+            icu
+          ]
+        )
+      }" \
+      --set DOTNET_ROOT "$out/lib/pixieditor"
+
+    runHook postInstall
+  '';
+
+  # strip breaks .NET binaries
+  dontStrip = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Universal editor for all your 2D needs";
+    longDescription = ''
+      PixiEditor is a universal 2D platform that aims to provide you with tools and features for all your 2D needs.
+      Create beautiful sprites for your games, animations, edit images, create logos. All packed in an eye-friendly dark theme
+    '';
+    homepage = "https://pixieditor.net/";
+    changelog = "https://forum.pixieditor.net/tags/c/open-beta/7/changelog";
+    license = lib.licenses.lgpl3Only;
+    mainProgram = "pixieditor";
+    platforms = [
+      "x86_64-linux"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryNativeCode
+      binaryBytecode
+    ];
+    maintainers = with lib.maintainers; [
+      griffi-gh
+    ];
+  };
+})
