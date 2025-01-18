From: "Sven Woelfel" <woelfel.pub@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] usbip-ssh: init at 0-unstable-2024-10-09
Date: Sat, 18 Jan 2025 18:53:34 +0000
Message-ID: <374864.patch.2773177fdfa6@nixpkgs.nixlore.dev>
In-Reply-To: <374864@nixpkgs.nixlore.dev>
References: <374864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374864/commits/2773177fdfa696eb03a320a895d6b101c30cea5d
X-GitHub-Login: kagehisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbip-ssh/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/us/usbip-ssh/package.nix

diff --git a/pkgs/by-name/us/usbip-ssh/package.nix b/pkgs/by-name/us/usbip-ssh/package.nix
new file mode 100644
index 000000000000..9a7009c062d2
--- /dev/null
+++ b/pkgs/by-name/us/usbip-ssh/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  perl,
+  openssh,
+  kmod,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "usbip-ssh";
+  version = "0-unstable-2024-10-09";
+
+  src = fetchFromGitHub {
+    owner = "turistu";
+    repo = "usbip-ssh";
+    rev = "1b38f2d7854048bf6129ffe992f3c9caa630e377";
+    hash = "sha256-3kGGMlIMTXnBVLgsZijc0yLbyaZZSDf7lr46mg0viWw=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    perl
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 usbip-ssh -t $out/bin
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/usbip-ssh --prefix PATH : ${
+      lib.makeBinPath [
+        perl
+        openssh
+        kmod
+      ]
+    }
+  '';
+
+  meta = {
+    homepage = "https://github.com/turistu/usbip-ssh";
+    description = "Import usb devices from another linux machine with ssh's connection forwarding mechanism";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kagehisa ];
+    mainProgram = "usbip-ssh";
+    platforms = lib.platforms.linux;
+  };
+})
