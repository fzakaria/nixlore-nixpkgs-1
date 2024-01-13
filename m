From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unrar-free: backport patch from upstream to fix darwin
Date: Sat, 13 Jan 2024 03:14:24 +0000
Message-ID: <280651.patch.0cbba0f7d6cf@nixpkgs.nixlore.dev>
In-Reply-To: <280651@nixpkgs.nixlore.dev>
References: <280651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280651/commits/0cbba0f7d6cfc7ac4aad123801f2474b1e3046f8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-free/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 29e384c39262..076ec5a767c4 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -1,6 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
+, fetchpatch
 , autoreconfHook
 , libarchive
 , pkg-config
@@ -17,6 +18,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-pNcbbHFcEzXKGKUg9nLM3NuUCgZFmFjFa4dXmUuuLYo";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "move-from-glibc-error-to-own-implementation.patch";
+      url = "https://gitlab.com/bgermann/unrar-free/-/commit/03f8453cbc04400defeb87b34515a9387a7b45a4.patch";
+      hash = "sha256-ZhF6Qz5mwzw9JZf/GJIfyB7xIT/BES4ne/JAAJG8kaY=";
+    })
+  ];
+
   nativeBuildInputs = [ autoreconfHook pkg-config ];
 
   buildInputs = [ libarchive ];
@@ -37,6 +46,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "unrar";
     maintainers = with lib.maintainers; [ thiagokokada ];
     platforms = lib.platforms.unix;
-    broken = stdenv.isDarwin;
   };
 })
