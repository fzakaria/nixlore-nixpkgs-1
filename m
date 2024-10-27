From: "Anthony Rabbito" <hello@anthonyrabbito.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Update pkgs/by-name/yu/yuki-iptv/package.nix
Date: Sun, 27 Oct 2024 15:56:56 +0000
Message-ID: <351691.patch.417cf6e80cbd@nixpkgs.nixlore.dev>
In-Reply-To: <351691@nixpkgs.nixlore.dev>
References: <351691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351691/commits/417cf6e80cbdbeb28dc755e5b4370cb91cceb164
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/yu/yuki-iptv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/yu/yuki-iptv/package.nix b/pkgs/by-name/yu/yuki-iptv/package.nix
index bcab6d8e7c7d..3746aa7ee7c0 100644
--- a/pkgs/by-name/yu/yuki-iptv/package.nix
+++ b/pkgs/by-name/yu/yuki-iptv/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
       --replace __DEB_VERSION__ ${version}
 
     substituteInPlace usr/lib/yuki-iptv/thirdparty/mpv.py \
-      --replace "ctypes.util.find_library('mpv')" "'${lib.makeLibraryPath [ mpv-unwrapped ]}/libmpv.so'"
+      --replace "ctypes.util.find_library('mpv')" "'${lib.getLib mpv-unwrapped}/lib/libmpv.so'"
   '';
 
   installPhase = ''
