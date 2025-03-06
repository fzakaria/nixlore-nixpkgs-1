From: "Phyzait Lu" <i@phyzait.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minbrowser: init at 1.34.1
Date: Thu, 06 Mar 2025 13:59:28 +0000
Message-ID: <387603.patch.5fe7957ee46a@nixpkgs.nixlore.dev>
In-Reply-To: <387603@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603/commits/5fe7957ee46a3268bc1157e25310a0a97b98a073
X-GitHub-Login: hilaolu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minbrowser/package.nix | 73 ++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/mi/minbrowser/package.nix

diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
new file mode 100644
index 000000000000..07bb397a83ed
--- /dev/null
+++ b/pkgs/by-name/mi/minbrowser/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  dpkg,
+  autoPatchelfHook,
+
+  libxkbcommon,
+  libxcb,
+  xorg,
+  alsa-lib,
+  nss,
+  at-spi2-core,
+  mesa,
+  cairo,
+  pango,
+  cups,
+  gtk3,
+  glib,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "min";
+  version = "1.34.1";
+
+  src = fetchurl {
+    url = "https://github.com/minbrowser/min/releases/download/v${finalAttrs.version}/min-${finalAttrs.version}-amd64.deb";
+    hash = "sha256-gpkjGYuHwBY3IwK5bXhzIPPosSTZ67hclmGLT4PTsG4=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libxkbcommon # libxkbcommon.so
+    libxcb # libxcb.so
+    at-spi2-core # libatspi.so
+    mesa # libdbm.so libexpat.so
+    cairo # libcairo.so
+    cups # libcups.so
+    gtk3 # libgtk-3.so
+    pango # libpango-1.0.so
+    (with xorg; [
+      libX11 # libX11.so
+      libXcomposite # libXcomposite.so
+      libXdamage # libXdamage.so
+      libXext # libXext.so
+      libXfixes # libXfixes.so
+      libXrandr # libXrandr.so
+    ])
+    nss # libnss3.so
+    alsa-lib # libasound.so
+    glib # libglib-2.0.so libgobject-2.0.so libgio.so
+    stdenv.cc.cc.lib # libgcc_s.so
+  ];
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A fast, minimal browser that protects your privacy";
+    homepage = "https://github.com/minbrowser/min";
+    changelog = "https://github.com/minbrowser/min/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kashw2 ];
+  };
+})
