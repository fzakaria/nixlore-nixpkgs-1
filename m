From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.184.10 -> 0.185.15
Date: Thu, 08 May 2025 15:43:46 +0000
Message-ID: <404938.c2863519970@nixpkgs.nixlore.dev>
In-Reply-To: <404938@nixpkgs.nixlore.dev>
References: <404938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404938#issuecomment-2863519970
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also:

this patch should fix the duplication issue without my fix PR:

```patch
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index 09d3748497dd..82b1adb52b70 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -121,6 +121,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./0001-linux-linker.patch
   ];
 
+  cargoPatches = [
+    # reqwest 0.12.15 is present both as a git-based crate and as the plain crates.io crate
+    ./remove-duplicate-dep.patch
+  ];
+
   postPatch =
     # Dynamically link WebRTC instead of static
     ''
@@ -129,7 +134,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-VPg7gSfGO7WM/1NFEZqTaVZKzcOwkwHrA2CjnW0bevY=";
+  cargoHash = "sha256-K/cK90Y1hfFl0kFw/G+6z/4GnSpx/38SwwtoEervGHk=";
 
   nativeBuildInputs =
     [
diff --git a/pkgs/by-name/ze/zed-editor/remove-duplicate-dep.patch b/pkgs/by-name/ze/zed-editor/remove-duplicate-dep.patch
new file mode 100644
index 000000000000..6d6dd619cb53
--- /dev/null
+++ b/pkgs/by-name/ze/zed-editor/remove-duplicate-dep.patch
@@ -0,0 +1,48 @@
+diff --git a/Cargo.lock b/Cargo.lock
+index 22427fb..75a924a 100644
+--- a/Cargo.lock
++++ b/Cargo.lock
+@@ -12162,43 +12162,6 @@ dependencies = [
+  "winreg 0.50.0",
+ ]
+ 
+-[[package]]
+-name = "reqwest"
+-version = "0.12.15"
+-source = "registry+https://github.com/rust-lang/crates.io-index"
+-checksum = "d19c46a6fdd48bc4dab94b6103fccc55d34c67cc0ad04653aad4ea2a07cd7bbb"
+-dependencies = [
+- "base64 0.22.1",
+- "bytes 1.10.1",
+- "futures-channel",
+- "futures-core",
+- "futures-util",
+- "http 1.3.1",
+- "http-body 1.0.1",
+- "http-body-util",
+- "hyper 1.6.0",
+- "hyper-util",
+- "ipnet",
+- "js-sys",
+- "log",
+- "mime",
+- "once_cell",
+- "percent-encoding",
+- "pin-project-lite",
+- "serde",
+- "serde_json",
+- "serde_urlencoded",
+- "sync_wrapper 1.0.2",
+- "tokio",
+- "tower 0.5.2",
+- "tower-service",
+- "url",
+- "wasm-bindgen",
+- "wasm-bindgen-futures",
+- "web-sys",
+- "windows-registry 0.4.0",
+-]
+-
+ [[package]]
+ name = "reqwest"
+ version = "0.12.15"

```
