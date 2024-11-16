From: "NovaViper" <coder.nova99@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: add conditional cmake flag for cudaSupport
Date: Sat, 16 Nov 2024 23:16:50 +0000
Message-ID: <356596.patch.5fbc2731f410@nixpkgs.nixlore.dev>
In-Reply-To: <356596@nixpkgs.nixlore.dev>
References: <356596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356596/commits/5fbc2731f4107f75bcd5bc5842dc16280d7ee5b3
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/digikam/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 39a61d7e0eb5..39f2443a2734 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -37,6 +37,8 @@
   x265,
   libGLX,
   libGLU,
+  cudaPackages,
+  enableCuda ? config.cudaSupport,
 
   kdePackages,
 
@@ -178,6 +180,7 @@ stdenv.mkDerivation (finalAttrs: {
     #(lib.cmakeBool "ENABLE_AKONADICONTACTSUPPORT" true)
     (lib.cmakeBool "ENABLE_MEDIAPLAYER" true)
     (lib.cmakeBool "ENABLE_APPSTYLES" true)
+    (lib.optionals enableCuda "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}")
   ];
 
   # Tests segfault for some reason…
