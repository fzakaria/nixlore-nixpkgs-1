From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reqable: init at 2.33.8
Date: Sun, 13 Apr 2025 23:38:15 +0000
Message-ID: <398468.patch.fc22dce55259@nixpkgs.nixlore.dev>
In-Reply-To: <398468@nixpkgs.nixlore.dev>
References: <398468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398468/commits/fc22dce552597ab7e5ef11fed57ba4faec222a20
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reqable/package.nix | 89 +++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/re/reqable/package.nix

diff --git a/pkgs/by-name/re/reqable/package.nix b/pkgs/by-name/re/reqable/package.nix
new file mode 100644
index 000000000000..1af746e697a1
--- /dev/null
+++ b/pkgs/by-name/re/reqable/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeBinaryWrapper,
+  fontconfig,
+  atk,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  harfbuzz,
+  libdbusmenu,
+  libdbusmenu-gtk3,
+  libepoxy,
+  libgcrypt,
+  libgpg-error,
+  lz4,
+  nspr,
+  nss,
+  pango,
+  util-linux,
+  xz,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "reqable";
+  version = "2.33.8";
+
+  src = fetchurl {
+    url = "https://github.com/reqable/reqable-app/releases/download/${finalAttrs.version}/reqable-app-linux-x86_64.deb";
+    hash = "sha256-YCuJpTDJNAHBhTrxl5qvtFnUm4VzhkJ66gaKHhWVBEU=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    atk
+    cairo
+    fontconfig
+    gdk-pixbuf
+    glib
+    gtk3
+    harfbuzz
+    libdbusmenu
+    libdbusmenu-gtk3
+    libepoxy
+    libgcrypt
+    libgpg-error
+    lz4
+    nspr
+    nss
+    pango
+    util-linux
+    xz
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    cp -r usr $out
+    substituteInPlace $out/share/applications/reqable.desktop \
+      --replace-fail "/usr/share/reqable/" ""
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    mkdir $out/bin
+    makeWrapper $out/share/reqable/reqable $out/bin/reqable \
+      --prefix LD_LIBRARY_PATH : $out/share/reqable/lib
+  '';
+
+  meta = {
+    description = "Generation API debugging and testing one-stop solution";
+    homepage = "https://reqable.com";
+    mainProgram = "reqable";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ emaryn ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
