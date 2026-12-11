From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] cdrtools: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:20:47 +0000
Message-ID: <601005.patch.f125f3f24f1a@nixpkgs.nixlore.dev>
In-Reply-To: <601005@nixpkgs.nixlore.dev>
References: <601005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601005/commits/f125f3f24f1ae3459852eead70c04415d0c03ac2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrtools/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cd/cdrtools/package.nix b/pkgs/by-name/cd/cdrtools/package.nix
index 52fcaf66825c..4ba02fd2f628 100644
--- a/pkgs/by-name/cd/cdrtools/package.nix
+++ b/pkgs/by-name/cd/cdrtools/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   m4,
   acl,
   libcap,
@@ -16,9 +17,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-qihDj0WO8/MUt58gKdsnZ52uHV/+FWm23ld0JRGRXoE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ m4 ];
 
-  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
+  buildInputs = [
+    bashNonInteractive # Shebangs of cdda2mp3 and cdda2ogg
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     acl
     libcap
   ];
