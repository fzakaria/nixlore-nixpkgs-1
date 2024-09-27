From: "casaca" <87252279+casaca24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picolisp: init at 24.6
Date: Fri, 27 Sep 2024 01:09:46 +0000
Message-ID: <344767.patch.798e329dc7b2@nixpkgs.nixlore.dev>
In-Reply-To: <344767@nixpkgs.nixlore.dev>
References: <344767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344767/commits/798e329dc7b2f95e6f37c5cfb7efd6919b0f4b31
X-GitHub-Login: casaca24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picolisp/package.nix | 68 ++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/pi/picolisp/package.nix

diff --git a/pkgs/by-name/pi/picolisp/package.nix b/pkgs/by-name/pi/picolisp/package.nix
new file mode 100644
index 000000000000..a86680156d45
--- /dev/null
+++ b/pkgs/by-name/pi/picolisp/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchurl,
+  pkg-config,
+  llvmPackages,
+  libffi,
+  readline,
+  openssl,
+}:
+
+let
+  inherit (llvmPackages) stdenv llvm;
+in
+stdenv.mkDerivation rec {
+  pname = "picolisp";
+  version = "24.6";
+
+  src = fetchurl {
+    url = "https://software-lab.de/picoLisp-${version}.tgz";
+    hash = "sha256-kSJFoaR3FMa/fkVvEZJywN0fryY7Vc7BzCPaO1sKAiI=";
+  };
+
+  nativeBuildInputs = [
+    llvm
+    pkg-config
+  ];
+
+  buildInputs = [
+    libffi
+    openssl
+    readline
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    (cd src && make)
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -m 555 -Dt $out/bin bin/*
+    install -m 444 -Dt $out/lib/picolisp ./{ext,lib}.l
+    cp -r lib $out/lib/picolisp
+    cp -r man $out
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    substituteInPlace $out/bin/{pil,vip} \
+      --replace-fail '/usr/bin' $out/bin --replace-fail '/usr/lib' $out/lib
+    substituteInPlace $out/bin/{psh,pty,watchdog} \
+      --replace-fail '/usr/bin' $out/bin
+    ln -sf $out/bin $out/lib/picolisp/bin
+  '';
+
+  meta = {
+    description = "Pragmatic Lisp dialect";
+    homepage = "https://picolisp.com";
+    mainProgram = "pil";
+    maintainers = [ lib.maintainers.casaca ];
+    platforms = lib.platforms.x86_64;
+    license = with lib.licenses; [
+      mit
+      x11
+    ];
+  };
+}
