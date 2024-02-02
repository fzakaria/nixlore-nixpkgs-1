From: "Sean Link" <sean.link@lightdeckdx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dav1d: add mingw support Part of a greater effort to get qtbase and qtmultimedia cross compiling for windows. - https://github.com/NixOS/nixpkgs/issues/274274 - https://github.com/NixOS/nixpkgs/issues/272538
Date: Fri, 02 Feb 2024 17:57:02 +0000
Message-ID: <285854.patch.694844bc9a15@nixpkgs.nixlore.dev>
In-Reply-To: <285854@nixpkgs.nixlore.dev>
References: <285854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285854/commits/694844bc9a15e6304c99c2659a32f6e30973f8eb
X-GitHub-Login: seanybaggins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/dav1d/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/dav1d/default.nix b/pkgs/development/libraries/dav1d/default.nix
index 1c8fcb6e6061..670f568e0b6a 100644
--- a/pkgs/development/libraries/dav1d/default.nix
+++ b/pkgs/development/libraries/dav1d/default.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     changelog = "https://code.videolan.org/videolan/dav1d/-/tags/${version}";
     # More technical: https://code.videolan.org/videolan/dav1d/blob/${version}/NEWS
     license = licenses.bsd2;
-    platforms = platforms.unix;
+    platforms = platforms.unix ++ platforms.windows;
     maintainers = with maintainers; [ primeos ];
   };
 }
