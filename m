From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ueviewer: add missing deps
Date: Sun, 20 Apr 2025 00:13:07 +0000
Message-ID: <400202.patch.a4b3b9d9e620@nixpkgs.nixlore.dev>
In-Reply-To: <400202@nixpkgs.nixlore.dev>
References: <400202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400202/commits/a4b3b9d9e62077600eb8fde6be8d91df5f20b303
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/ueviewer/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ue/ueviewer/package.nix b/pkgs/by-name/ue/ueviewer/package.nix
index 935c638d76e4..510184096cab 100644
--- a/pkgs/by-name/ue/ueviewer/package.nix
+++ b/pkgs/by-name/ue/ueviewer/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   fetchpatch,
   unstableGitUpdater,
+  libGL,
   libpng,
+  libX11,
   perl,
   SDL2,
   zlib,
@@ -62,6 +64,8 @@ gccStdenv.mkDerivation (finalAttrs: {
       zlib
     ]
     ++ lib.optionals (!gccStdenv.hostPlatform.isDarwin) [
+      libGL
+      libX11
       SDL2
     ];
 
