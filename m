From: "croots" <38054423+croots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Add initial breseq derivation
Date: Wed, 09 Apr 2025 23:58:11 +0000
Message-ID: <397531.patch.c5dfa14a1505@nixpkgs.nixlore.dev>
In-Reply-To: <397531@nixpkgs.nixlore.dev>
References: <397531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397531/commits/c5dfa14a1505c4969908d10c738ea4a681ef5087
X-GitHub-Login: croots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breseq/package.nix | 57 ++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/br/breseq/package.nix

diff --git a/pkgs/by-name/br/breseq/package.nix b/pkgs/by-name/br/breseq/package.nix
new file mode 100644
index 000000000000..0b2ca29ee4f2
--- /dev/null
+++ b/pkgs/by-name/br/breseq/package.nix
@@ -0,0 +1,57 @@
+{ stdenv, lib, fetchFromGitHub,
+libz,
+autoconf,
+automake,
+libtool,
+perl,
+R,
+bowtie2}:
+
+stdenv.mkDerivation rec {
+    name = "breseq-${version}";
+    version = "0.39.0";
+
+    src = fetchFromGitHub {
+        owner = "barricklab";
+        repo = "breseq";
+        rev = "v${version}";
+        sha256 = "DsDX2oGn7Ex50Wnp1phJjCziCzZIeeZOHriUGJbejsk=";
+    };
+
+    buildInputs = [
+        perl
+        libz
+        autoconf
+        automake
+        libtool
+    ];
+
+  REQUIRED_R = R.outPath;
+  REQUIRED_BOWTIE = bowtie2.outPath;
+
+  buildPhase = ''
+    ./bootstrap.sh
+    ./configure --prefix=$out/unwrapped
+    make -s
+  '';
+
+  installPhase = ''
+    make install
+    mkdir $out/bin
+    touch $out/bin/breseq
+    touch $out/bin/gdtools
+    echo -e "#! /usr/bin/bash\n\nexport PATH=$REQUIRED_R/bin:$REQUIRED_BOWTIE/bin:\$PATH\n\nexec $out/unwrapped/bin/breseq \$@" >> $out/bin/breseq
+    echo -e "#! /usr/bin/bash\n\nexport PATH=$REQUIRED_R/bin:$REQUIRED_BOWTIE/bin:\$PATH\n\nexec $out/unwrapped/bin/gdtools \$@" >> $out/bin/gdtools
+    chmod +x $out/bin/breseq
+    chmod +x $out/bin/gdtools
+    find $out -type f -exec patchelf --shrink-rpath '{}' \; -exec strip '{}' \; 2>/dev/null
+  '';
+
+  meta = with lib; {
+    description = "A computational pipeline for finding mutations relative to a reference sequence in short-read DNA re-sequencing data.";
+    homepage = "https://github.com/barricklab/breseq";
+    license = with lib.licenses; [ gpl2 gpl3 ];
+    maintainers = with maintainers; [ croots ];
+    platforms = platforms.all;
+    };
+}
