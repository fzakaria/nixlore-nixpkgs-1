From: "Danylo Kondratiev" <knightpp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] guile-lsp-server: init at 0.4.7
Date: Mon, 21 Apr 2025 20:59:25 +0000
Message-ID: <400634.patch.e203028e4061@nixpkgs.nixlore.dev>
In-Reply-To: <400634@nixpkgs.nixlore.dev>
References: <400634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400634/commits/e203028e40616e5d929b8f0043256cdcd6468e33
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-lsp-server/package.nix | 67 ++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-lsp-server/package.nix

diff --git a/pkgs/by-name/gu/guile-lsp-server/package.nix b/pkgs/by-name/gu/guile-lsp-server/package.nix
new file mode 100644
index 000000000000..26a2258ffcc6
--- /dev/null
+++ b/pkgs/by-name/gu/guile-lsp-server/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  guile,
+  stdenv,
+  fetchFromGitea,
+  pkg-config,
+  bash,
+  makeWrapper,
+  guile-json-rpc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-lsp-server";
+  version = "0.4.7";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "rgherdt";
+    repo = "scheme-lsp-server";
+    tag = finalAttrs.version;
+    hash = "sha256-XNzon1l6CnCd4RasNrHHxWEBNhyaHXgdNLsvjvRLbfk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    guile
+  ];
+
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    guile-json-rpc
+  ];
+
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  preConfigure = ''
+    cd guile
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/guile-lsp-server \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          guile
+          bash
+        ]
+      } \
+      --set GUILE_AUTO_COMPILE 0 \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH" \
+      --argv0 $out/bin/guile-lsp-server
+  '';
+
+  meta = {
+    homepage = "https://codeberg.org/rgherdt/scheme-lsp-server";
+    description = "An LSP server for Guile";
+    mainProgram = "guile-lsp-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ knightpp ];
+    platforms = guile.meta.platforms;
+  };
+})
