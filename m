From: "Frothy" <76622149+FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agbcc: init at 0-unstable-2023-09-03
Date: Sat, 28 Sep 2024 00:59:08 +0000
Message-ID: <344982.patch.74cd96e25907@nixpkgs.nixlore.dev>
In-Reply-To: <344982@nixpkgs.nixlore.dev>
References: <344982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344982/commits/74cd96e2590789af42543749ebe1bfd91be0eb75
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agbcc/package.nix | 88 +++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/ag/agbcc/package.nix

diff --git a/pkgs/by-name/ag/agbcc/package.nix b/pkgs/by-name/ag/agbcc/package.nix
new file mode 100644
index 000000000000..199c1750f247
--- /dev/null
+++ b/pkgs/by-name/ag/agbcc/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  pkgsCross,
+  fetchFromGitHub,
+}:
+stdenv.mkDerivation {
+  pname = "agbcc";
+  version = "0-unstable-2023-09-03";
+
+  src = fetchFromGitHub {
+    owner = "pret";
+    repo = "agbcc";
+    rev = "bfa92a1c98ce039a7df833beefa612fea65d3874";
+    hash = "sha256-yQ4k2gkc8TwPBxHnXvpD0hqv19QP2CAnQMiFZv9Sje0=";
+  };
+
+  NIX_CFLAGS_COMPILE = [
+    "-Wno-error"
+    "-Wno-error=format-security"
+    "-Wno-error=incompatible-pointer-types"
+  ];
+
+  nativeBuildInputs = [ pkgsCross.arm-embedded.buildPackages.binutils ];
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace libc/Makefile --replace-fail "/bin/bash" "${stdenv.shell}"
+    substituteInPlace gcc_arm/configure --replace-fail "main(){return(0);}" "int main(){return(0);}"
+
+    runHook postPatch
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    make -e -C gcc old
+    mv gcc/old_agbcc .
+
+    make -e -C gcc
+    mv gcc/agbcc .
+
+    cd gcc_arm
+    ./configure --target=arm-elf --host=i386-linux-gnu
+    make cc1 && cd ..
+    mv gcc_arm/cc1 agbcc_arm
+
+    make -C libgcc
+    mv libgcc/libgcc.a .
+
+    make -C libc
+    mv libc/libc.a .
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp old_agbcc $out/bin
+    cp agbcc_arm $out/bin
+    cp agbcc $out/bin
+
+    mkdir -p $out/include
+    cp -r libc/include/* $out/include
+    cp ginclude/* $out/include
+
+    mkdir -p $out/lib
+    cp libgcc.a $out/lib
+    cp libc.a $out/lib
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GCC reworked to match games compiled for the Game Boy Advance";
+    homepage = "https://github.com/pret/agbcc";
+    license = lib.licenses.gpl2;
+    mainProgram = "agbcc";
+    platforms = with lib.platforms; linux ++ darwin;
+    maintainers = with lib.maintainers; [
+      FrothyMarrow
+      NotAShelf
+    ];
+  };
+}
