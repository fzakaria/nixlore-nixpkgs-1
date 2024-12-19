From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.1
Date: Thu, 19 Dec 2024 13:01:51 +0000
Message-ID: <366178.c2553840162@nixpkgs.nixlore.dev>
In-Reply-To: <366178@nixpkgs.nixlore.dev>
References: <366178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366178#issuecomment-2553840162
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could patch the lookup directory easily:
```diff
--- a/src/wasm_bindgen.rs
+++ b/src/wasm_bindgen.rs
@@ -233,10 +233,15 @@ impl WasmBindgen {
 
     /// Get the installation directory for the wasm-bindgen executable.
     async fn install_dir() -> anyhow::Result<PathBuf> {
-        let bindgen_dir = dirs::data_local_dir()
-            .expect("user should be running on a compatible operating system")
-            .join("dioxus/wasm-bindgen/");
+        let tool_dir = if let Ok(dir) = std::env::var("DIOXUS_TOOL_DIR") {
+            PathBuf::from(dir)
+        } else {
+            dirs::data_local_dir()
+                .expect("user should be running on a compatible operating system")
+                .join("dioxus/")
+        };
 
+        let bindgen_dir = tool_dir.join("wasm-bindgen/");
         fs::create_dir_all(&bindgen_dir).await?;
 
         Ok(bindgen_dir)
```
```nix
postFixup = ''
  mkdir -p $out/libexec/wasm-bindgen
  ln -s ${wasm-bindgen-cli}/bin/wasm-bindgen $out/libexec/wasm-bindgen/wasm-bindgen-${wasm-bindgen-cli.version}

  wrapProgram $out/bin/dx \
    --set DIOXUS_TOOL_DIR "$out/libexec"
'';
```
Only issue is that the error messages aren't very helpful in the event you have a version mismatch:
```shell
> dx serve --example hello_world --platform web
12:59:23 [dev] Failed to verify tooling: I/O Error: No such file or directory (os error 2)
dx will proceed, but you might run into errors later.
12:59:23 [dev] Build failed: Other(Failed to write main executable)

Caused by:
    0: Failed to generate wasm-bindgen bindings
    1: No such file or directory (os error 2)
```
Though I suppose we could also patch the error message too?
