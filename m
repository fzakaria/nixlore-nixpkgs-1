From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tremor-rs: fix errors caused by new warning
Date: Wed, 18 Dec 2024 07:12:37 +0000
Message-ID: <366089.patch.12613eac4041@nixpkgs.nixlore.dev>
In-Reply-To: <366089@nixpkgs.nixlore.dev>
References: <366089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366089/commits/12613eac4041b8a4f2b2556e7e374213e5c23ddf
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tremor-rs/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/tremor-rs/default.nix b/pkgs/tools/misc/tremor-rs/default.nix
index 3f66e591ef96..897fe98394e6 100644
--- a/pkgs/tools/misc/tremor-rs/default.nix
+++ b/pkgs/tools/misc/tremor-rs/default.nix
@@ -43,8 +43,10 @@ rustPlatform.buildRustPackage rec {
   # error: `log_error` isn't a valid `#[macro_export]` argument
   # note: `#[deny(invalid_macro_export_arguments)]` implied by `#[deny(warnings)]`
   postPatch = ''
-    substituteInPlace src/lib.rs \
-      --replace '#![deny(' '#![warn('
+    shopt -s globstar
+    substituteInPlace **/*.rs \
+      --replace-quiet '#![deny(warnings)]' ""
+    shopt -u globstar
   '';
 
   # TODO export TREMOR_PATH($out/lib) variable
