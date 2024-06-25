From: "Adrien Langou" <adrien.langou@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryninja: init at 4.0.0
Date: Tue, 25 Jun 2024 21:10:17 +0000
Message-ID: <322496.patch.04fda2b9a042@nixpkgs.nixlore.dev>
In-Reply-To: <322496@nixpkgs.nixlore.dev>
References: <322496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322496/commits/04fda2b9a04248238517d48ccd40c022854a455d
X-GitHub-Login: Rookeur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/binary-ninja/package.nix | 80 ++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/bi/binary-ninja/package.nix

diff --git a/pkgs/by-name/bi/binary-ninja/package.nix b/pkgs/by-name/bi/binary-ninja/package.nix
new file mode 100644
index 000000000000..02c5ee8b174b
--- /dev/null
+++ b/pkgs/by-name/bi/binary-ninja/package.nix
@@ -0,0 +1,80 @@
+{ stdenv
+, lib
+, fetchurl
+, unzip
+, autoPatchelfHook
+, dbus
+, fontconfig
+, freetype
+, fvwm3
+, glxinfo
+, libGLU
+, libxkbcommon
+, wayland
+, x11basic
+, xcbproto
+, xcbutil
+, xcbutilimage
+, xcbutilkeysyms
+, xcbutilrenderutil
+, xcbutilwm
+, xcbutilxrm
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "binary-ninja";
+  version = "4.0.0";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20240625203027/https://cdn.binary.ninja/installers/binaryninja_free_linux.zip";
+    hash = "sha256-Q9CR3UVPzFzCHFrMxIdGrQ0RqL0L566MBZnGG/3nOB4=";
+  };
+
+  nativeBuildInputs = [
+    unzip
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    dbus
+    fontconfig
+    freetype
+    fvwm3
+    glxinfo
+    libGLU
+    libxkbcommon
+    stdenv.cc.cc.lib
+    wayland
+    x11basic
+    xcbproto
+    xcbutil
+    xcbutilimage
+    xcbutilkeysyms
+    xcbutilrenderutil
+    xcbutilwm
+    xcbutilxrm
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/
+    cp -R . $out/
+
+    mkdir $out/bin
+    ln -s $out/binaryninja $out/bin/binaryninja
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Interactive decompiler, disassembler, debugger";
+    homepage = "https://binary.ninja/";
+    license = {
+      fullName = "Binaryninja Non-Commercial License Agreement";
+      url = "https://docs.binary.ninja/about/license.html";
+      free = false;
+    };
+    mainProgram = "binaryninja";
+    maintainers = with maintainers; [ rookeur ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
