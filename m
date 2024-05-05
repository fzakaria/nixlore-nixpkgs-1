From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dtv-scan-tables: use `finalAttrs` pattern instead of `rec`
Date: Sun, 05 May 2024 17:40:25 +0000
Message-ID: <309331.patch.aba8e4477852@nixpkgs.nixlore.dev>
In-Reply-To: <309331@nixpkgs.nixlore.dev>
References: <309331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309331/commits/aba8e44778523cb4824ecc9ed6854930d47b389d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dt/dtv-scan-tables/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dt/dtv-scan-tables/package.nix b/pkgs/by-name/dt/dtv-scan-tables/package.nix
index fdd18cec8df4..2458ea4b663b 100644
--- a/pkgs/by-name/dt/dtv-scan-tables/package.nix
+++ b/pkgs/by-name/dt/dtv-scan-tables/package.nix
@@ -4,12 +4,12 @@
 , v4l-utils
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dtv-scan-tables";
   version = "2022-04-30-57ed29822750";
 
   src = fetchurl {
-    url = "https://linuxtv.org/downloads/${pname}/${pname}-${version}.tar.bz2";
+    url = "https://linuxtv.org/downloads/dtv-scan-tables/dtv-scan-tables-${finalAttrs.version}.tar.bz2";
     hash = "sha256-amJoqjkkWTePo6E5IvwBWj+mP/gi9LDWTTPXE1Cm7J4=";
   };
 
@@ -45,4 +45,4 @@ stdenv.mkDerivation rec {
     '';
     maintainers = with maintainers; [ yarny ];
   };
-}
+})
