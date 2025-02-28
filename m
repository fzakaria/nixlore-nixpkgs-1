From: "chikoyeat" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell/ghcup: init at v0.1.50.1
Date: Fri, 28 Feb 2025 18:26:58 +0000
Message-ID: <385862.patch.879aec8835b6@nixpkgs.nixlore.dev>
In-Reply-To: <385862@nixpkgs.nixlore.dev>
References: <385862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385862/commits/879aec8835b628e4421cab5f4b3f2a8d2765baa3
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/haskell/ghcup/default.nix           | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/development/tools/haskell/ghcup/default.nix

diff --git a/pkgs/development/tools/haskell/ghcup/default.nix b/pkgs/development/tools/haskell/ghcup/default.nix
new file mode 100644
index 000000000000..5f80bc7f0ed5
--- /dev/null
+++ b/pkgs/development/tools/haskell/ghcup/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  makeWrapper,
+  curl,
+  gmp,
+  gnupg,
+  libffi,
+  libiconv,
+  ncurses,
+  zlib,
+  openssl,
+  stdenvNoCC,
+  bash,
+  coreutils,
+  fetchurl,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ghcup";
+  version = "0.1.50.1";
+
+  src = fetchurl {
+    url = "https://downloads.haskell.org/~ghcup/${finalAttrs.version}/x86_64-linux-ghcup-${finalAttrs.version}";
+    hash = "sha256-s0hv7t5Xj+ywQnWkXYGHCIw/3Fltb0CqshTCFeq9siM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [
+    curl
+    gmp
+    libffi
+    ncurses
+    zlib
+    openssl
+  ] ++ lib.optional stdenv.isDarwin libiconv;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp $src $out/bin/ghcup
+    chmod +x $out/bin/ghcup
+
+    runHook postInstall
+  '';
+
+  fixupPhase = ''
+    runHook preFixup
+    wrapProgram $out/bin/ghcup \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          curl
+          gnupg
+          bash
+          coreutils
+        ]
+      }
+    runHook postFixup
+  '';
+
+  meta = {
+    description = "GHCup Haskell toolchain installer";
+    longDescription = ''
+      GHCup is an installer for the general purpose language Haskell.
+      It can install the Glasgow Haskell Compiler (GHC), the Haskell build tool
+      Cabal, the Haskell-centric IDE-compatible server HLS, and the
+      Haskell-centric build tool Stack.
+    '';
+    homepage = "https://www.haskell.org/ghcup/";
+    changelog = "https://github.com/haskell/ghcup-hs/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.qxrein ];
+    platforms = lib.platforms.unix;
+    mainProgram = "ghcup";
+  };
+})
