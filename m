From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foxtrotgps: fix for GCC 14
Date: Fri, 03 Jan 2025 13:51:43 +0000
Message-ID: <370609.patch.e20c21e12cf1@nixpkgs.nixlore.dev>
In-Reply-To: <370609@nixpkgs.nixlore.dev>
References: <370609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370609/commits/e20c21e12cf12c4ae68732eec4f4ade3855f2191
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxtrotgps/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/foxtrotgps/package.nix b/pkgs/by-name/fo/foxtrotgps/package.nix
index 43e176471a5c..b915c758eb40 100644
--- a/pkgs/by-name/fo/foxtrotgps/package.nix
+++ b/pkgs/by-name/fo/foxtrotgps/package.nix
@@ -65,6 +65,8 @@ stdenv.mkDerivation rec {
     ))
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   postUnpack = ''
     cp -R ${srcs.screenshots} $sourceRoot/doc/screenshots
     chmod -R u+w $sourceRoot/doc/screenshots
