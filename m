From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] rust-analyzer/test-neovim-lsp: format
Date: Thu, 07 Nov 2024 19:38:12 +0000
Message-ID: <354304.patch.fe713828828a@nixpkgs.nixlore.dev>
In-Reply-To: <354304@nixpkgs.nixlore.dev>
References: <354304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354304/commits/fe713828828a1796bb9e9e50150145b912ea8826
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/rust-analyzer/test-neovim-lsp.nix    | 125 ++++++++++--------
 1 file changed, 69 insertions(+), 56 deletions(-)

diff --git a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix b/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
index 49be63a2b99c..9e7219763b89 100644
--- a/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
+++ b/pkgs/development/tools/rust/rust-analyzer/test-neovim-lsp.nix
@@ -1,62 +1,75 @@
-{ runCommand, cargo, neovim, rust-analyzer, rustc }:
-runCommand "test-neovim-rust-analyzer" {
-  nativeBuildInputs = [ cargo neovim rust-analyzer rustc ];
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
 
-  testRustSrc = /* rust */ ''
-    fn main() {
-      let mut var = vec![None];
-      var.push(Some("hello".to_owned()));
-    }
-  '';
+    testRustSrc = ''
+      fn main() {
+        let mut var = vec![None];
+        var.push(Some("hello".to_owned()));
+      }
+    '';
 
-  # NB. Wait for server done type calculations before sending `hover` request,
-  # otherwise it would return `{unknown}`.
-  # Ref: https://github.com/rust-lang/rust-analyzer/blob/7b11fdeb681c12002861b9804a388efde81c9647/docs/dev/lsp-extensions.md#server-status
-  nvimConfig = /* lua */ ''
-    local caps = vim.lsp.protocol.make_client_capabilities()
-    caps["experimental"] = { serverStatusNotification = true }
-    vim.lsp.buf_attach_client(vim.api.nvim_get_current_buf(), vim.lsp.start_client({
-      cmd = { "rust-analyzer" },
-      capabilities = caps,
-      handlers = {
-        ["experimental/serverStatus"] = function(_, msg, ctx)
-          if msg.health == "ok" then
-            if msg.quiescent then
-              vim.cmd("goto 23") -- let mut |var =...
-              vim.lsp.buf.hover()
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
             end
-          else
-            print("error: server status is not ok: ")
-            vim.cmd("q")
-          end
-        end,
-        ["textDocument/hover"] = function(_, msg, ctx)
-          if msg then
-            -- Keep newlines.
-            io.write(msg.contents.value)
-            vim.cmd("q")
-          end
-        end,
-      },
-      on_error = function(code)
-        print("error: " .. code)
-        vim.cmd("q")
-      end
-    }))
-  '';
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
 
-} ''
-  # neovim requires a writable HOME.
-  export HOME="$(pwd)"
+  }
+  ''
+    # neovim requires a writable HOME.
+    export HOME="$(pwd)"
 
-  cargo new --bin test-rust-analyzer
-  cd test-rust-analyzer
-  cat <<<"$testRustSrc" >src/main.rs
-  cat <<<"$nvimConfig" >script.lua
+    cargo new --bin test-rust-analyzer
+    cd test-rust-analyzer
+    cat <<<"$testRustSrc" >src/main.rs
+    cat <<<"$nvimConfig" >script.lua
 
-  # `-u` doesn't work
-  result="$(nvim --headless +'lua dofile("script.lua")' src/main.rs)"
-  echo "$result"
-  [[ "$result" == *"var: Vec<Option<String>>"* ]]
-  touch $out
-''
+    # `-u` doesn't work
+    result="$(nvim --headless +'lua dofile("script.lua")' src/main.rs)"
+    echo "$result"
+    [[ "$result" == *"var: Vec<Option<String>>"* ]]
+    touch $out
+  ''
