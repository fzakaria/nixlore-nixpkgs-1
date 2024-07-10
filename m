From: "kylelovestoad" <kylelovestoad@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mouse_m908: init at 3.4
Date: Wed, 10 Jul 2024 08:51:23 +0000
Message-ID: <326060.patch.0c9432431565@nixpkgs.nixlore.dev>
In-Reply-To: <326060@nixpkgs.nixlore.dev>
References: <326060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326060/commits/0c9432431565769fd56ba8de751b3e2a51503d92
X-GitHub-Login: kylelovestoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mouse_m908: follow editorconfig
mouse_m908: apply requested changes
mouse_m908: fix dependency issue
---
 pkgs/by-name/mo/mouse_m908/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/mo/mouse_m908/package.nix

diff --git a/pkgs/by-name/mo/mouse_m908/package.nix b/pkgs/by-name/mo/mouse_m908/package.nix
new file mode 100644
index 000000000000..e41e9de62cbf
--- /dev/null
+++ b/pkgs/by-name/mo/mouse_m908/package.nix
@@ -0,0 +1,49 @@
+{ stdenv
+, lib
+, libusb1
+, installShellFiles
+, fetchFromGitHub
+, pkg-config
+}: stdenv.mkDerivation (finalAttrs: {
+  name = "mouse_m908";
+  version = "3.4";
+
+  nativeBuildInputs = [ pkg-config installShellFiles ];
+
+  buildInputs = [ libusb1.dev ];
+
+  src = fetchFromGitHub {
+    owner = "dokutan";
+    repo = "mouse_m908";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-sCAvjNpJYkp4G0KkDJtHOBR1vc80DZJtWR2W9gakkzQ=";
+  };
+
+  # Uses proper nix directories rather than the ones specified in the makefile
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin \
+      $out/share/doc \
+      $out/share/doc/mouse_m908 \
+      $out/lib/udev/rules.d
+
+    cp mouse_m908 $out/bin/mouse_m908 && \
+    cp mouse_m908.rules $out/lib/udev/rules.d && \
+    cp examples/* $out/share/doc/mouse_m908 && \
+    cp README.md $out/share/doc/mouse_m908 && \
+    cp keymap.md $out/share/doc/mouse_m908 && \
+    installManPage mouse_m908.1
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/dokutan/mouse_m908";
+    description = "Control various Redragon gaming mice from Linux, BSD and Haiku";
+    mainProgram = "mouse_m908";
+    license = lib.licenses.gpl3Plus;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ kylelovestoad ];
+  };
+})
