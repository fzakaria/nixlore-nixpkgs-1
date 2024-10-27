From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/by-name/yu/yuki-iptv/package.nix
Date: Sun, 27 Oct 2024 15:56:54 +0000
Message-ID: <351691.patch.0c4765dd8071@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/0c4765dd8071632d32b9c384a7ef491d95d8e0e1
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index a80f5b769a94..31fd3fc71be2 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -44,14 +44,6 @@ stdenv.mkDerivation rec {
     wand
   ];
 
-  preFixup = ''
-    buildPythonPath "$out $pythonPath"
-
-    wrapProgram $out/bin/yuki-iptv \
-      --prefix PYTHONPATH : "$program_PYTHONPATH" \
-      --set GI_TYPELIB_PATH "${glib.out}/lib/girepository-1.0:${gobject-introspection.out}/lib/girepository-1.0" \
-  '';
-
   postPatch = ''
     substituteInPlace usr/lib/yuki-iptv/yuki-iptv.py \
       --replace __DEB_VERSION__ ${version}
