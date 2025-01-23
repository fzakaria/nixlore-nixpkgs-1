From: "OlivierLDff" <OlivierLDff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Thu, 23 Jan 2025 07:58:10 +0000
Message-ID: <373461.c2609093496@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2609093496
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the web-viewer and zen & arc browser (with nasm) on macos:
![CleanShot 2025-01-23 at 8  54 43@2x](https://github.com/user-attachments/assets/0e90643e-3427-45ab-a6cb-14ebbbe0342c)

started with `nix run .#rerun -- --web-viewer`

Do you want me to add the `nasm` thingy in this PR, or a separate one? I tested locally and just adding the feature flag, the `nasm` CLI does the trick.

```diff
diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 7d44bbbdc4aa..3fb91c67988f 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   protobuf,
   rustfmt,
+  nasm,
   # buildInputs
   freetype,
   glib,
@@ -48,6 +49,7 @@ rustPlatform.buildRustPackage rec {
   buildFeatures = [
     "native_viewer"
     "web_viewer"
+    "nasm"
   ];
 
   # When web_viewer is compiled, the wasm webviewer first needs to be built
@@ -77,6 +79,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
     protobuf
     rustfmt
+    nasm
   ];
```
