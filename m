From: "Jaco Malan" <jacomalan.12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eigenwallet: init at 2.0.3
Date: Thu, 03 Jul 2025 13:55:26 +0000
Message-ID: <422100.patch.e08918b3d744@nixpkgs.nixlore.dev>
In-Reply-To: <422100@nixpkgs.nixlore.dev>
References: <422100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422100/commits/e08918b3d744cc103491745007fe0b6345e083a6
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ei/eigenwallet/package.nix | 52 +++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ei/eigenwallet/package.nix

diff --git a/pkgs/by-name/ei/eigenwallet/package.nix b/pkgs/by-name/ei/eigenwallet/package.nix
new file mode 100644
index 000000000000..fb96c27c1cf1
--- /dev/null
+++ b/pkgs/by-name/ei/eigenwallet/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+  dpkg,
+  autoPatchelfHook,
+  cairo,
+  gdk-pixbuf,
+  webkitgtk_4_1,
+  gtk3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "eigenwallet";
+  version = "2.0.3";
+
+  src = fetchurl {
+    url = "https://github.com/eigenwallet/core/releases/download/${finalAttrs.version}/UnstoppableSwap_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-2uOsZ6IvaQes+FYGQ0cNYlySzjyNwf/3fqk3DJzN+WI=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    cairo
+    gdk-pixbuf
+    webkitgtk_4_1
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    mv {usr/bin,usr/share} $out
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Protocol and desktop application for swapping Monero and Bitcoin";
+    homepage = "https://unstoppableswap.net";
+    maintainers = with lib.maintainers; [ JacoMalan1 ];
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "unstoppableswap-gui-rs";
+  };
+})
