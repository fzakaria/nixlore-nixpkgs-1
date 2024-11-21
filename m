From: =?utf-8?q?Paw_M=C3=B8ller?= <pawsen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] urh: add wrapGAppsHook3 (#357400)
Date: Thu, 21 Nov 2024 09:55:02 +0000
Message-ID: <357845.patch.94389bb1ffe4@nixpkgs.nixlore.dev>
In-Reply-To: <357845@nixpkgs.nixlore.dev>
References: <357845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357845/commits/94389bb1ffe481edcabde7153345b30789b540ba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96ae446175c49a2437fc42e07a2cf9ccc3a04788)
---
 pkgs/by-name/ur/urh/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
index 53f5cfa9c15c..bdb6a2efce6d 100644
--- a/pkgs/by-name/ur/urh/package.nix
+++ b/pkgs/by-name/ur/urh/package.nix
@@ -2,6 +2,7 @@
 , hackrf, rtl-sdr, airspy, limesuite, libiio
 , libbladeRF
 , qt5
+, wrapGAppsHook3
 , USRPSupport ? false, uhd }:
 
 python3Packages.buildPythonApplication rec {
@@ -15,7 +16,7 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-4Fe2+BUdnVdNQHqZeftXLabn/vTzgyynOtqy0rAb0Rk=";
   };
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [ qt5.wrapQtAppsHook wrapGAppsHook3 ];
   buildInputs = [ hackrf rtl-sdr airspy limesuite libiio libbladeRF ]
     ++ lib.optional USRPSupport uhd
     ++ lib.optional stdenv.hostPlatform.isLinux qt5.qtwayland;
