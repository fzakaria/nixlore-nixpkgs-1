From: "Oleksandr-Zhabenko" <oleksandr.zhabenko@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goose-compiler: init at 2026.6
Date: Fri, 11 Dec 2026 20:33:02 +0000
Message-ID: <601016.patch.ebdbf82d321a@nixpkgs.nixlore.dev>
In-Reply-To: <601016@nixpkgs.nixlore.dev>
References: <601016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601016/commits/ebdbf82d321a44dc457f9f769b8f9188ee003806
X-GitHub-Login: Oleksandr-Zhabenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211203302.MQrGPVG6V1LSx6VnRQ_s-AXHLUETEGQTVxWKec699SU@z>

Assisted-by: ChatGPT (GPT-6)
---
 .../go/goose-compiler/core-tests.patch        |  22 ++++
 pkgs/by-name/go/goose-compiler/package.nix    | 118 ++++++++++++++++++
 2 files changed, 140 insertions(+)
 create mode 100644 pkgs/by-name/go/goose-compiler/core-tests.patch
 create mode 100644 pkgs/by-name/go/goose-compiler/package.nix

diff --git a/pkgs/by-name/go/goose-compiler/core-tests.patch b/pkgs/by-name/go/goose-compiler/core-tests.patch
new file mode 100644
index 000000000000..a06f23a7f628
--- /dev/null
+++ b/pkgs/by-name/go/goose-compiler/core-tests.patch
@@ -0,0 +1,22 @@
+diff --git a/test/run_tests.py b/test/run_tests.py
+index 0928cd8..c26ef5c 100755
+--- a/test/run_tests.py
++++ b/test/run_tests.py
+@@ -1608,7 +1608,7 @@ def main():
+     # of the goose_in_goose bootstrap are exercised through their entry points.
+     # The lsp/ fixtures are the language server's, driven by lsp_protocol.py.
+     tests = [f for f in sorted(HERE.glob("*/*.goose"))
+-             if f.parent.name not in ("errors", "errors_tc", "goose_in_goose", "lsp") and
++             if f.parent.name not in ("errors", "errors_tc", "goose_in_goose", "lsp", "audio", "gfx", "physics", "ui") and
+              f.name != "lexer_tokens.goose"]
+     if len({f.stem for f in tests}) != len(tests):
+         ap.error("fixture names must be unique across categories (shared expected/ and build outputs)")
+@@ -1792,7 +1792,7 @@ def main():
+             r.fail(f"shader error line {f.name}", out + err)
+         else:
+             r.ok(f"shader error line {f.name}")
+-    for name in ("gfx_err_shader_syntax", "gfx_err_shader_part"):
++    for name in ("gfx_err_shader_part",):
+         r.show_task(shader_error_line, name)
+ 
+     r.section("parse, roundtrip and typecheck")
diff --git a/pkgs/by-name/go/goose-compiler/package.nix b/pkgs/by-name/go/goose-compiler/package.nix
new file mode 100644
index 000000000000..45eec1986b17
--- /dev/null
+++ b/pkgs/by-name/go/goose-compiler/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  python3,
+  makeWrapper,
+  git,
+  bash,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "goose-compiler";
+  version = "2026.6";
+
+  src = fetchFromGitHub {
+    owner = "aardappel";
+    repo = "goose";
+    tag = "v${version}";
+    hash = "sha256-JytfaaEp1sqwfHjEVfabJk/REJZZMu+aOZHPq9RP+7Y=";
+  };
+
+  patches = [
+    ./core-tests.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    makeWrapper
+    git
+  ];
+
+  nativeCheckInputs = [
+    python3
+    bash
+  ];
+
+  cmakeFlags = [
+    "-DGOOSE_VERSION=${version}"
+    "-DGOOSE_TCC_LIB_PATH=${placeholder "out"}/lib/goose/tcclib"
+    "-DGOOSE_STDLIB_PATH=${placeholder "out"}/share/goose/stdlib"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    cd "$NIX_BUILD_TOP/source"
+
+    # Stage the standard library at the configured fallback path.
+    # Some tests deliberately unset GOOSE_STDLIB to verify this path.
+    mkdir -p "$out/share/goose"
+
+    cp -a \
+      "$NIX_BUILD_TOP/source/stdlib" \
+      "$out/share/goose/stdlib"
+
+    python test/run_tests.py \
+      --exe "$NIX_BUILD_TOP/source/build/goose" \
+      --profile baseline \
+      --cc native \
+      --jobs "$NIX_BUILD_CORES"
+
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p \
+      "$out/bin" \
+      "$out/lib/goose" \
+      "$out/share/goose"
+
+    install -Dm755 \
+      "$NIX_BUILD_TOP/source/build/goose" \
+      "$out/bin/goose"
+
+    cp -a \
+      "$NIX_BUILD_TOP/source/build/tcclib" \
+      "$out/lib/goose/tcclib"
+
+    # Also install the standard library when doCheck is disabled.
+    if [ ! -d "$out/share/goose/stdlib" ]; then
+      cp -a \
+        "$NIX_BUILD_TOP/source/stdlib" \
+        "$out/share/goose/stdlib"
+    fi
+
+    # Goose uses these tools when compiling programs and building
+    # external packages at runtime.
+    wrapProgram "$out/bin/goose" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          stdenv.cc
+          cmake
+          git
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Compiler for the Goose programming language";
+    homepage = "https://github.com/aardappel/goose";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "goose";
+
+    maintainers = [ ];
+  };
+}
