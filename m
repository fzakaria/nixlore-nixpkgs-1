From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 22:24:54 +0000
Message-ID: <275377.c1863556648@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1863556648
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Minimal patch that fixes the build:

```diff
diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
index 5ab831adb2d9..abd85b8059fe 100644
--- a/pkgs/development/web/deno/default.nix
+++ b/pkgs/development/web/deno/default.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     # upstream uses lld on aarch64-darwin for faster builds
     # within nix lld looks for CoreFoundation rather than CoreFoundation.tbd and fails
-    substituteInPlace .cargo/config.toml --replace '"-C", "link-arg=-fuse-ld=lld"' ""
+    substituteInPlace .cargo/config.toml --replace '"link-arg=-fuse-ld=lld"' ""
   '';
 
   # uses zlib-ng but can't dynamically link yet
@@ -39,9 +39,10 @@ rustPlatform.buildRustPackage rec {
     protobuf
     installShellFiles
   ];
   buildInputs = lib.optionals stdenv.isDarwin (
     [ libiconv darwin.libobjc ] ++
-    (with darwin.apple_sdk.frameworks; [ Security CoreServices Metal Foundation QuartzCore ])
+    (with darwin.apple_sdk.frameworks; [ Security CoreServices Metal MetalPerformanceShaders Foundation QuartzCore ])
   );
 
   # work around "error: unknown warning group '-Wunused-but-set-parameter'"
```
