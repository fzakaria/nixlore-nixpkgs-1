From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: fix darwin builds
Date: Wed, 30 Oct 2024 07:47:48 +0000
Message-ID: <352305.patch.32abce05f165@nixpkgs.nixlore.dev>
In-Reply-To: <352305@nixpkgs.nixlore.dev>
References: <352305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352305/commits/32abce05f165cfc4de15bb6f9c1db4b2924f32b0
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove unnecessary deps, update platforms.
---
 pkgs/by-name/wr/wrangler/package.nix | 40 ++++++++++++++++------------
 1 file changed, 23 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 65845f5dc131..41db1bf4a379 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -27,19 +27,25 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-8EItfBV2n2rnXPCTYjDZlr/tdlEn8YOdIzOsj35w5gQ=";
   };
 
-  buildInputs = [
-    llvmPackages.libcxx
-    llvmPackages.libunwind
-    musl
-    xorg.libX11
-  ];
+  buildInputs =
+    [
+      llvmPackages.libcxx
+      llvmPackages.libunwind
+    ]
+    ++ lib.optionals (stdenv.isLinux) [
+      musl # not used, but requires extra work to remove
+      xorg.libX11 # for the clipboardy package
+    ];
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-    nodejs
-    pnpm_9.configHook
-  ];
+  nativeBuildInputs =
+    [
+      makeWrapper
+      nodejs
+      pnpm_9.configHook
+    ]
+    ++ lib.optionals (stdenv.isLinux) [
+      autoPatchelfHook
+    ];
 
   # @cloudflare/vitest-pool-workers wanted to run a server as part of the build process
   # so I simply removed it
@@ -91,10 +97,10 @@ stdenv.mkDerivation (finalAttrs: {
       ryand56
     ];
     mainProgram = "wrangler";
-    # cpp is required for building workerd.
-    # workerd is used for some wrangler subcommands.
-    # non-linux platforms may experience errors
-    # on certain subcommands due to this issue.
-    platforms = [ "x86_64-linux" ];
+    # Tunneling and other parts of wrangler, which require workerd won't run on
+    # other systems where precompiled binaries are not provided, but most
+    # commands are will still work everywhere.
+    # Potential improvements: build workerd from source instead.
+    inherit (nodejs.meta) platforms;
   };
 })
