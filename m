From: "cardealerT" <tcardillo@student.unimelb.edu.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kraken2: init at 2.1.5
Date: Mon, 28 Apr 2025 14:39:20 +0000
Message-ID: <402555.patch.5b7798d764fb@nixpkgs.nixlore.dev>
In-Reply-To: <402555@nixpkgs.nixlore.dev>
References: <402555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402555/commits/5b7798d764fb173690c31e882eb11c0b058131da
X-GitHub-Login: armadilloT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: awwpotato <awwpotato@voidq.com>
Co-Authored-By: A1egator <140679159+a1egator@users.noreply.github.com>
---
 pkgs/by-name/kr/kraken2/package.nix | 80 +++++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/kr/kraken2/package.nix

diff --git a/pkgs/by-name/kr/kraken2/package.nix b/pkgs/by-name/kr/kraken2/package.nix
new file mode 100644
index 000000000000..ea4453125ca7
--- /dev/null
+++ b/pkgs/by-name/kr/kraken2/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  rsync,
+  perl,
+  wget,
+  zlib,
+  python3,
+  llvmPackages,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kraken2";
+  version = "2.1.5";
+
+  src = fetchFromGitHub {
+    owner = "DerrickWood";
+    repo = "kraken2";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9ZW29SXWzy/fZreOmNnjywwlaSReZXnqq+uzGsuWP2g=";
+  };
+
+  nativeBuildInputs = [
+    perl
+    makeWrapper
+  ];
+
+  buildInputs =
+    [ zlib.dev ]
+    # TODO: may mismatch LLVM version (#79818)
+    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  installPhase = ''
+    runHook preInstall
+
+    substituteInPlace install_kraken2.sh \
+      --replace-fail ${lib.escapeShellArg ''KRAKEN2_DIR=$(perl -MCwd=abs_path -le 'print abs_path(shift)' "$1")''} 'KRAKEN2_DIR="$1"'
+    ./install_kraken2.sh "$out/libexec/kraken2"
+
+    mkdir -p $out/bin
+    ln -s $out/libexec/kraken2/kraken2 $out/bin
+    ln -s $out/libexec/kraken2/kraken2-build $out/bin
+    ln -s $out/libexec/kraken2/kraken2-inspect $out/bin
+    ln -s $out/libexec/kraken2/k2 $out/bin
+    for file in $out/libexec/kraken2/* ; do
+      if [ -x "$file" ] ; then
+        wrapProgram "$file" \
+          --prefix PATH : $out/libexec/kraken2:${
+            lib.makeBinPath [
+              wget
+              perl
+              rsync
+              python3
+            ]
+          }
+        fi
+      done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "The second version of the Kraken taxonomic sequence classification system.";
+    homepage = "https://ccb.jhu.edu/software/kraken2/";
+    downloadPage = "https://github.com/DerrickWood/kraken2";
+    changelog = "https://github.com/DerrickWood/kraken2/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
+      cardealerT
+      A1egator
+      jbedo
+    ];
+  };
+})
