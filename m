From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htop: make postPatch linux only to match dependency
Date: Thu, 13 Mar 2025 01:47:36 +0000
Message-ID: <389413.patch.c71a0f716812@nixpkgs.nixlore.dev>
In-Reply-To: <389413@nixpkgs.nixlore.dev>
References: <389413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389413/commits/c71a0f716812b40a97ae3416e7ad210b19358118
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from 1ab8d18f0fec8ff8f38de4aa9d0f19fceb2c2ae3
---
 pkgs/tools/system/htop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
index 2fe34e2e5511..eba4a390e77c 100644
--- a/pkgs/tools/system/htop/default.nix
+++ b/pkgs/tools/system/htop/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     let
       libnlPath = lib.getLib libnl;
     in
-    ''
+    lib.optionalString stdenv.hostPlatform.isLinux ''
       substituteInPlace configure.ac \
         --replace-fail /usr/include/libnl3 ${lib.getDev libnl}/include/libnl3
       substituteInPlace linux/LibNl.c \
