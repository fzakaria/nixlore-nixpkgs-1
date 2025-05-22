From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pagefind: add versionCheckHook
Date: Thu, 22 May 2025 02:40:49 +0000
Message-ID: <409621.patch.ba7e1d75dd3f@nixpkgs.nixlore.dev>
In-Reply-To: <409621@nixpkgs.nixlore.dev>
References: <409621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409621/commits/ba7e1d75dd3f6d049e3e4e12622d289d9c407edb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pagefind/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/pagefind/default.nix b/pkgs/applications/misc/pagefind/default.nix
index bbfc5b7e51ac..7d2864a4de2b 100644
--- a/pkgs/applications/misc/pagefind/default.nix
+++ b/pkgs/applications/misc/pagefind/default.nix
@@ -12,6 +12,7 @@
   npmHooks,
   python3,
   rustc,
+  versionCheckHook,
   wasm-bindgen-cli_0_2_92,
   wasm-pack,
 }:
@@ -168,6 +169,12 @@ rustPlatform.buildRustPackage rec {
 
   buildFeatures = [ "extended" ];
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
   meta = {
     description = "Generate low-bandwidth search index for your static website";
     homepage = "https://pagefind.app/";
