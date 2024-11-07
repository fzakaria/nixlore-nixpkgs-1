From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] rust-analyzer-unwrapped: move to by-name
Date: Thu, 07 Nov 2024 19:38:17 +0000
Message-ID: <354304.patch.2fa0afb7fd6b@nixpkgs.nixlore.dev>
In-Reply-To: <354304@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304/commits/2fa0afb7fd6b1211f44da8cbd160070945768d9a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rust-analyzer-unwrapped/package.nix    | 84 +++++++++++++++++++
 .../test-neovim-lsp.nix                       | 75 +++++++++++++++++
 .../ru/rust-analyzer-unwrapped/wrapper.nix    | 21 +++++
 .../tools/rust/rust-analyzer/default.nix      | 84 -------------------
 .../rust/rust-analyzer/test-neovim-lsp.nix    | 75 -----------------
 .../tools/rust/rust-analyzer/wrapper.nix      | 21 -----
 pkgs/top-level/all-packages.nix               |  3 +-
 7 files changed, 181 insertions(+), 182 deletions(-)
 create mode 100644 pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
 create mode 100644 pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
 delete mode 100644 pkgs/development/tools/rust/rust-analyzer/default.nix
 delete mode 100644 pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
 delete mode 100644 pkgs/development/tools/rust/rust-analyzer/wrapper.nix

diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
new file mode 100644
index 000000000000..7c1c1484edd8
--- /dev/null
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cmake,
+  libiconv,
+  useMimalloc ? false,
+  doCheck ? true,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rust-analyzer-unwrapped";
+  version = "2024-11-11";
+  cargoHash = "sha256-lzbk/APerZih7+1ZxBKl0rUHCJJA8W8RIqalEfu+MFI=";
+
+  src = fetchFromGitHub {
+    owner = "rust-lang";
+    repo = "rust-analyzer";
+    rev = version;
+    hash = "sha256-TDI1s2Sc/rpMLwful1NcTjYBbqzbQ4Mjw5PPOuOXVfg=";
+  };
+
+  cargoBuildFlags = [
+    "--bin"
+    "rust-analyzer"
+    "--bin"
+    "rust-analyzer-proc-macro-srv"
+  ];
+  cargoTestFlags = [
+    "--package"
+    "rust-analyzer"
+    "--package"
+    "proc-macro-srv-cli"
+  ];
+
+  # Code format check requires more dependencies but don't really matter for packaging.
+  # So just ignore it.
+  checkFlags = [ "--skip=tidy::check_code_formatting" ];
+
+  nativeBuildInputs = lib.optional useMimalloc cmake;
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  buildFeatures = lib.optional useMimalloc "mimalloc";
+
+  env.CFG_RELEASE = version;
+
+  inherit doCheck;
+  preCheck = lib.optionalString doCheck ''
+    export RUST_SRC_PATH=${rustPlatform.rustLibSrc}
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    versionOutput="$($out/bin/rust-analyzer --version)"
+    echo "'rust-analyzer --version' returns: $versionOutput"
+    [[ "$versionOutput" == "rust-analyzer ${version}" ]]
+    runHook postInstallCheck
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    # FIXME: Pass overrided `rust-analyzer` once `buildRustPackage` also implements #119942
+    # FIXME: test script can't find rust std lib so hover doesn't return expected result
+    # https://github.com/NixOS/nixpkgs/pull/354304
+    # tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
+  };
+
+  meta = with lib; {
+    description = "Modular compiler frontend for the Rust language";
+    homepage = "https://rust-analyzer.github.io";
+    license = with licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with maintainers; [ oxalica ];
+    mainProgram = "rust-analyzer";
+  };
+}
diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
new file mode 100644
index 000000000000..9e7219763b89
--- /dev/null
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/test-neovim-lsp.nix
@@ -0,0 +1,75 @@
+{
+  runCommand,
+  cargo,
+  neovim,
+  rust-analyzer,
+  rustc,
+}:
+runCommand "test-neovim-rust-analyzer"
+  {
+    nativeBuildInputs = [
+      cargo
+      neovim
+      rust-analyzer
+      rustc
+    ];
+
+    testRustSrc = ''
+      fn main() {
+        let mut var = vec![None];
+        var.push(Some("hello".to_owned()));
+      }
+    '';
+
+    # NB. Wait for server done type calculations before sending `hover` request,
+    # otherwise it would return `{unknown}`.
+    # Ref: https://github.com/rust-lang/rust-analyzer/blob/7b11fdeb681c12002861b9804a388efde81c9647/docs/dev/lsp-extensions.md#server-status
+    nvimConfig = ''
+      local caps = vim.lsp.protocol.make_client_capabilities()
+      caps["experimental"] = { serverStatusNotification = true }
+      vim.lsp.buf_attach_client(vim.api.nvim_get_current_buf(), vim.lsp.start_client({
+        cmd = { "rust-analyzer" },
+        capabilities = caps,
+        handlers = {
+          ["experimental/serverStatus"] = function(_, msg, ctx)
+            if msg.health == "ok" then
+              if msg.quiescent then
+                vim.cmd("goto 23") -- let mut |var =...
+                vim.lsp.buf.hover()
+              end
+            else
+              print("error: server status is not ok: ")
+              vim.cmd("q")
+            end
+          end,
+          ["textDocument/hover"] = function(_, msg, ctx)
+            if msg then
+              -- Keep newlines.
+              io.write(msg.contents.value)
+              vim.cmd("q")
+            end
+          end,
+        },
+        on_error = function(code)
+          print("error: " .. code)
+          vim.cmd("q")
+        end
+      }))
+    '';
+
+  }
+  ''
+    # neovim requires a writable HOME.
+    export HOME="$(pwd)"
+
+    cargo new --bin test-rust-analyzer
+    cd test-rust-analyzer
+    cat <<<"$testRustSrc" >src/main.rs
+    cat <<<"$nvimConfig" >script.lua
+
+    # `-u` doesn't work
+    result="$(nvim --headless +'lua dofile("script.lua")' src/main.rs)"
+    echo "$result"
+    [[ "$result" == *"var: Vec<Option<String>>"* ]]
+    touch $out
+  ''
diff --git a/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix b/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
new file mode 100644
index 000000000000..cfd03a62a601
--- /dev/null
+++ b/pkgs/by-name/ru/rust-analyzer-unwrapped/wrapper.nix
@@ -0,0 +1,21 @@
+{
+  rustPlatform,
+  runCommand,
+  makeWrapper,
+  rust-analyzer-unwrapped,
+  pname ? "rust-analyzer",
+  version ? rust-analyzer-unwrapped.version,
+  # Use name from `RUST_SRC_PATH`
+  rustSrc ? rustPlatform.rustLibSrc,
+}:
+runCommand "${pname}-${version}"
+  {
+    inherit pname version;
+    inherit (rust-analyzer-unwrapped) src meta;
+    nativeBuildInputs = [ makeWrapper ];
+  }
+  ''
+    mkdir -p $out/bin
+    makeWrapper ${rust-analyzer-unwrapped}/bin/rust-analyzer $out/bin/rust-analyzer \
+      --set-default RUST_SRC_PATH "${rustSrc}"
+  ''
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
deleted file mode 100644
index 7c1c1484edd8..000000000000
--- a/pkgs/development/tools/rust/rust-analyzer/default.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  cmake,
-  libiconv,
-  useMimalloc ? false,
-  doCheck ? true,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "rust-analyzer-unwrapped";
-  version = "2024-11-11";
-  cargoHash = "sha256-lzbk/APerZih7+1ZxBKl0rUHCJJA8W8RIqalEfu+MFI=";
-
-  src = fetchFromGitHub {
-    owner = "rust-lang";
-    repo = "rust-analyzer";
-    rev = version;
-    hash = "sha256-TDI1s2Sc/rpMLwful1NcTjYBbqzbQ4Mjw5PPOuOXVfg=";
-  };
-
-  cargoBuildFlags = [
-    "--bin"
-    "rust-analyzer"
-    "--bin"
-    "rust-analyzer-proc-macro-srv"
-  ];
-  cargoTestFlags = [
-    "--package"
-    "rust-analyzer"
-    "--package"
-    "proc-macro-srv-cli"
-  ];
-
-  # Code format check requires more dependencies but don't really matter for packaging.
-  # So just ignore it.
-  checkFlags = [ "--skip=tidy::check_code_formatting" ];
-
-  nativeBuildInputs = lib.optional useMimalloc cmake;
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    libiconv
-  ];
-
-  buildFeatures = lib.optional useMimalloc "mimalloc";
-
-  env.CFG_RELEASE = version;
-
-  inherit doCheck;
-  preCheck = lib.optionalString doCheck ''
-    export RUST_SRC_PATH=${rustPlatform.rustLibSrc}
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    versionOutput="$($out/bin/rust-analyzer --version)"
-    echo "'rust-analyzer --version' returns: $versionOutput"
-    [[ "$versionOutput" == "rust-analyzer ${version}" ]]
-    runHook postInstallCheck
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    # FIXME: Pass overrided `rust-analyzer` once `buildRustPackage` also implements #119942
-    # FIXME: test script can't find rust std lib so hover doesn't return expected result
-    # https://github.com/NixOS/nixpkgs/pull/354304
-    # tests.neovim-lsp = callPackage ./test-neovim-lsp.nix { };
-  };
-
-  meta = with lib; {
-    description = "Modular compiler frontend for the Rust language";
-    homepage = "https://rust-analyzer.github.io";
-    license = with licenses; [
-      mit
-      asl20
-    ];
-    maintainers = with maintainers; [ oxalica ];
-    mainProgram = "rust-analyzer";
-  };
-}
diff --git a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix b/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
deleted file mode 100644
index 9e7219763b89..000000000000
--- a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  runCommand,
-  cargo,
-  neovim,
-  rust-analyzer,
-  rustc,
-}:
-runCommand "test-neovim-rust-analyzer"
-  {
-    nativeBuildInputs = [
-      cargo
-      neovim
-      rust-analyzer
-      rustc
-    ];
-
-    testRustSrc = ''
-      fn main() {
-        let mut var = vec![None];
-        var.push(Some("hello".to_owned()));
-      }
-    '';
-
-    # NB. Wait for server done type calculations before sending `hover` request,
-    # otherwise it would return `{unknown}`.
-    # Ref: https://github.com/rust-lang/rust-analyzer/blob/7b11fdeb681c12002861b9804a388efde81c9647/docs/dev/lsp-extensions.md#server-status
-    nvimConfig = ''
-      local caps = vim.lsp.protocol.make_client_capabilities()
-      caps["experimental"] = { serverStatusNotification = true }
-      vim.lsp.buf_attach_client(vim.api.nvim_get_current_buf(), vim.lsp.start_client({
-        cmd = { "rust-analyzer" },
-        capabilities = caps,
-        handlers = {
-          ["experimental/serverStatus"] = function(_, msg, ctx)
-            if msg.health == "ok" then
-              if msg.quiescent then
-                vim.cmd("goto 23") -- let mut |var =...
-                vim.lsp.buf.hover()
-              end
-            else
-              print("error: server status is not ok: ")
-              vim.cmd("q")
-            end
-          end,
-          ["textDocument/hover"] = function(_, msg, ctx)
-            if msg then
-              -- Keep newlines.
-              io.write(msg.contents.value)
-              vim.cmd("q")
-            end
-          end,
-        },
-        on_error = function(code)
-          print("error: " .. code)
-          vim.cmd("q")
-        end
-      }))
-    '';
-
-  }
-  ''
-    # neovim requires a writable HOME.
-    export HOME="$(pwd)"
-
-    cargo new --bin test-rust-analyzer
-    cd test-rust-analyzer
-    cat <<<"$testRustSrc" >src/main.rs
-    cat <<<"$nvimConfig" >script.lua
-
-    # `-u` doesn't work
-    result="$(nvim --headless +'lua dofile("script.lua")' src/main.rs)"
-    echo "$result"
-    [[ "$result" == *"var: Vec<Option<String>>"* ]]
-    touch $out
-  ''
diff --git a/pkgs/development/tools/rust/rust-analyzer/wrapper.nix b/pkgs/development/tools/rust/rust-analyzer/wrapper.nix
deleted file mode 100644
index cfd03a62a601..000000000000
--- a/pkgs/development/tools/rust/rust-analyzer/wrapper.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  rustPlatform,
-  runCommand,
-  makeWrapper,
-  rust-analyzer-unwrapped,
-  pname ? "rust-analyzer",
-  version ? rust-analyzer-unwrapped.version,
-  # Use name from `RUST_SRC_PATH`
-  rustSrc ? rustPlatform.rustLibSrc,
-}:
-runCommand "${pname}-${version}"
-  {
-    inherit pname version;
-    inherit (rust-analyzer-unwrapped) src meta;
-    nativeBuildInputs = [ makeWrapper ];
-  }
-  ''
-    mkdir -p $out/bin
-    makeWrapper ${rust-analyzer-unwrapped}/bin/rust-analyzer $out/bin/rust-analyzer \
-      --set-default RUST_SRC_PATH "${rustSrc}"
-  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc48643c5fa2..a70c46b10798 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7081,8 +7081,7 @@ with pkgs;
   opensyclWithRocm = opensycl.override { rocmSupport = true; };
 
   rustfmt = rustPackages.rustfmt;
-  rust-analyzer-unwrapped = callPackage ../development/tools/rust/rust-analyzer { };
-  rust-analyzer = callPackage ../development/tools/rust/rust-analyzer/wrapper.nix { };
+  rust-analyzer = callPackage ../by-name/ru/rust-analyzer-unwrapped/wrapper.nix { };
   rust-bindgen-unwrapped = callPackage ../development/tools/rust/bindgen/unwrapped.nix { };
   rust-bindgen = callPackage ../development/tools/rust/bindgen { };
   rust-cbindgen = callPackage ../development/tools/rust/cbindgen {
