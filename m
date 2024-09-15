From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruff: use proper rust-jemalloc-sys-unprefixed dependency
Date: Sun, 15 Sep 2024 22:20:20 +0000
Message-ID: <342161.patch.6a78cc3cd2ce@nixpkgs.nixlore.dev>
In-Reply-To: <342161@nixpkgs.nixlore.dev>
References: <342161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342161/commits/6a78cc3cd2ce9dc2b212918289b7a1677ad251a4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruff/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 79c70c88f65c..25994f5c8f7b 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -5,7 +5,7 @@
   installShellFiles,
   stdenv,
   darwin,
-  rust-jemalloc-sys,
+  rust-jemalloc-sys-unprefixed,
   ruff-lsp,
   nix-update-script,
   testers,
@@ -31,17 +31,10 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  # Revert the change made in https://github.com/astral-sh/ruff/pull/13299
-  # It was causing linking issues: https://github.com/NixOS/nixpkgs/pull/341674#issuecomment-2351172084
-  postPatch = ''
-    substituteInPlace crates/ruff_benchmark/Cargo.toml \
-      --replace-fail '"unprefixed_malloc_on_supported_platforms"' ' '
-  '';
-
   nativeBuildInputs = [ installShellFiles ];
 
   buildInputs = [
-    rust-jemalloc-sys
+    rust-jemalloc-sys-unprefixed
   ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
