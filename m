From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint: skip unstable test
Date: Thu, 20 Feb 2025 06:31:59 +0000
Message-ID: <383569.patch.4398ca4b1b5e@nixpkgs.nixlore.dev>
In-Reply-To: <383569@nixpkgs.nixlore.dev>
References: <383569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383569/commits/4398ca4b1b5ef568e64c29f5d5a5d8872e5c7016
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
index 5bcc34e6ba58..bb0f04ba2f5c 100644
--- a/pkgs/by-name/dp/dprint/package.nix
+++ b/pkgs/by-name/dp/dprint/package.nix
@@ -6,7 +6,6 @@
   installShellFiles,
   testers,
   nix-update-script,
-  deno,
   dprint,
 }:
 
@@ -31,18 +30,14 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];
 
-  nativeCheckInputs = [
-    # Used in unsafe_ignore_cert test
-    # https://github.com/dprint/dprint/blob/00e8f5e9895147b20fe70a0e4e5437bd54d928e8/crates/dprint/src/utils/url.rs#L527
-    deno
-  ];
-
   checkFlags = [
     # Require creating directory and network access
     "--skip=plugins::cache_fs_locks::test"
     "--skip=utils::lax_single_process_fs_flag::test"
     # Require cargo is running
     "--skip=utils::process::test"
+    # Requires deno for the testing, and making unstable results on darwin
+    "--skip=utils::url::test::unsafe_ignore_cert"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
