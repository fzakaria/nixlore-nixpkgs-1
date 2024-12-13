From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] librist: avoid rebuild on Linux for now
Date: Fri, 13 Dec 2024 22:00:25 +0000
Message-ID: <365036.patch.ab935537ea19@nixpkgs.nixlore.dev>
In-Reply-To: <365036@nixpkgs.nixlore.dev>
References: <365036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365036/commits/ab935537ea1973b933082a3628ed4df330311a4d
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/librist/package.nix b/pkgs/by-name/li/librist/package.nix
index 2ec83378faeb..8e19eb061555 100644
--- a/pkgs/by-name/li/librist/package.nix
+++ b/pkgs/by-name/li/librist/package.nix
@@ -22,7 +22,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-xWqyQl3peB/ENReMcDHzIdKXXCYOJYbhhG8tcSh36dY=";
   };
 
-  patches = [
+  # avoid rebuild on Linux for now
+  patches = lib.optionals stdenv.isDarwin [
     # https://code.videolan.org/rist/librist/-/issues/192
     ./no-brew-darwin.diff
   ];
