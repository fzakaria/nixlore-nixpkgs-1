From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi-unwrapped: fix update script; use finalAttrs
Date: Thu, 27 Feb 2025 00:10:40 +0000
Message-ID: <385409.c2686487295@nixpkgs.nixlore.dev>
In-Reply-To: <385409@nixpkgs.nixlore.dev>
References: <385409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385409#issuecomment-2686487295
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



Looks good to me! Produced the following diff when run with `nix run nixpkgs#nix-update -- yazi-unwrapped -u` (successfully!):
```diff
diff --git i/pkgs/by-name/ya/yazi-unwrapped/package.nix w/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 91812c39dd6d..14d97d43dc30 100644
--- i/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ w/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -9,13 +9,13 @@
   rust-jemalloc-sys,
 }:
 let
-  version = "25.2.11";
+  version = "25.2.26";
 
   code_src = fetchFromGitHub {
     owner = "sxyazi";
     repo = "yazi";
     tag = "v${version}";
-    hash = "sha256-yVpSoEmEA+/XF/jlJqKdkj86m8IZLAbrxDxz5ZnmP78=";
+    hash = "sha256-DqhqpQRCSBTGonL9+bP7pA3mO2CemlbhwzShVdrL1/0=";
   };
 
   man_src = fetchFromGitHub {
@@ -38,11 +38,11 @@ rustPlatform.buildRustPackage {
   sourceRoot = code_src.name;
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-AfXi68PNrYj6V6CYIPZT0t2l5KYTYrIzJgrcEPLW8FM=";
+  cargoHash = "sha256-xg37aypFKY0ZG9GOkygTHlOAjqkTuhLNKo8Fz6MF2ZY=";
 
   env.YAZI_GEN_COMPLETIONS = true;
   env.VERGEN_GIT_SHA = "Nixpkgs";
-  env.VERGEN_BUILD_DATE = "2025-02-11";
+  env.VERGEN_BUILD_DATE = "2025-02-26";
 
   nativeBuildInputs = [ installShellFiles ];
   buildInputs = [ rust-jemalloc-sys ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];
```


`nix-build -A yazi-unwrapped` completed successfully and produced working binaries.
