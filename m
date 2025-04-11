From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espup: use writableTmpDirAsHomeHook
Date: Fri, 11 Apr 2025 20:11:33 +0000
Message-ID: <398001.patch.c58937727310@nixpkgs.nixlore.dev>
In-Reply-To: <398001@nixpkgs.nixlore.dev>
References: <398001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398001/commits/c589377273105d6f7a20c825db147228e137952f
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/espup/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
index 94a47fd236b0..8e60ada716f5 100644
--- a/pkgs/by-name/es/espup/package.nix
+++ b/pkgs/by-name/es/espup/package.nix
@@ -11,6 +11,7 @@
   stdenv,
   darwin,
   testers,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -51,9 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   checkFlags = [
     # makes network calls
