From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update pkgs/by-name/yu/yuki-iptv/package.nix
Date: Sun, 27 Oct 2024 15:56:55 +0000
Message-ID: <351691.patch.604165582acd@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/604165582acded386a43b7d437e790962a46096e
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index 31fd3fc71be2..bcab6d8e7c7d 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -48,10 +48,6 @@ stdenv.mkDerivation rec {
     substituteInPlace usr/lib/yuki-iptv/yuki-iptv.py \
       --replace __DEB_VERSION__ ${version}
 
-    substituteInPlace usr/bin/yuki-iptv \
-      --replace "#!/bin/sh" "#!${bash}/bin/sh" \
-      --replace "python3" "${python3}/bin/python3"
-
     substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
       --replace "ctypes.util.find_library('mpv')" "'${lib.makeLibraryPath [ mpv-unwrapped ]}/libmpv.so'"
   '';
