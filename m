From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] liblzf: init at 3.6
Date: Thu, 27 Feb 2025 23:09:38 +0000
Message-ID: <385666.patch.088e734e1bed@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/088e734e1bed886a15609a50680a4eeec2d80c34
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblzf/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/li/liblzf/package.nix

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
new file mode 100644
index 000000000000..c28e1dd9a692
--- /dev/null
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchurl,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "liblzf";
+  version = "3.6";
+
+  # used for changelog and test file
+  cvsTag = "rel-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+
+  src = fetchurl {
+    url = "http://dist.schmorp.de/liblzf/liblzf-${finalAttrs.version}.tar.gz";
+    hash = "sha256-nF3gH3ucyuQMP2GdJqer7JmGwGw20mDBec7dBLiftGo=";
+  };
+
+  doCheck = true;
+
+  preCheck = ''
+    cat > test.c <<'EOF'
+    #include <stdio.h>
+    #include <string.h>
+    #include "lzf.h"
+
+    int main(void) {
+        const char *test = "liblzf test for nixpkgs";
+        char compressed[100];
+        char decompressed[100];
+
+        unsigned int clen = lzf_compress(test, strlen(test), compressed, sizeof(compressed));
+        if (!clen) return 1;
+
+        unsigned int dlen = lzf_decompress(compressed, clen, decompressed, sizeof(decompressed));
+        if (!dlen) return 2;
+
+        decompressed[dlen] = '\0';
+        return strcmp(test, decompressed) != 0;
+    }
+    EOF
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    $CC $CFLAGS -g test.c -o test -L. -llzf -Wl,-rpath,$PWD
+
+    ./test
+
+    runHook postCheck
+  '';
+
+  meta = {
+    homepage = "http://software.schmorp.de/pkg/liblzf.html";
+    description = "LibLZF is a very small data compression library.";
+    changelog = "http://cvs.schmorp.de/liblzf/Changes?pathrev=rel-$finalAttrs.cvsTag}";
+    license = with lib.licenses; [
+      bsd2
+      gpl2Plus
+    ];
+    maintainers = with lib.maintainers; [
+      tetov
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
