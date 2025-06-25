From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] speakersafetyd: remove unused attributes; use `finalAttrs`
Date: Wed, 25 Jun 2025 23:28:47 +0000
Message-ID: <420070.patch.b0104a221003@nixpkgs.nixlore.dev>
In-Reply-To: <420070@nixpkgs.nixlore.dev>
References: <420070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420070/commits/b0104a221003649e9b46d8060896efebfd90d970
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakersafetyd/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index f9f83113fd7b..79092541d6a2 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -5,21 +5,20 @@
   fetchFromGitHub,
   pkg-config,
   alsa-lib,
-  rust,
   udevCheckHook,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "speakersafetyd";
   version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "speakersafetyd";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-ULAGdYUfeMlPki6DT2vD+tvDqKMxJtG16o/+7+ERsv4=";
   };
-  useFetchCargoVendor = true;
+
   cargoHash = "sha256-DnOnqi60JsRX8yqEM/5zZ3yX/rk85/ruwL3aW1FRXKg=";
 
   nativeBuildInputs = [
@@ -58,4 +57,4 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     platforms = platforms.linux;
   };
-}
+})
