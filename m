From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibniz: drop
Date: Tue, 08 Apr 2025 01:06:18 +0000
Message-ID: <396959.patch.d82996a4ef20@nixpkgs.nixlore.dev>
In-Reply-To: <396959@nixpkgs.nixlore.dev>
References: <396959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396959/commits/d82996a4ef203bf0b268e70edbb64d62d8b29c30
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ib/ibniz/package.nix | 32 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/ib/ibniz/package.nix

diff --git a/pkgs/by-name/ib/ibniz/package.nix b/pkgs/by-name/ib/ibniz/package.nix
deleted file mode 100644
index c8dc3636ef61..000000000000
--- a/pkgs/by-name/ib/ibniz/package.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  SDL,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ibniz";
-  version = "1.18";
-
-  src = fetchurl {
-    url = "http://www.pelulamu.net/ibniz/${pname}-${version}.tar.gz";
-    sha256 = "10b4dka8zx7y84m1a58z9j2vly8mz9aw9wn8z9vx9av739j95wp2";
-  };
-
-  buildInputs = [ SDL ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ibniz $out/bin
-  '';
-
-  meta = with lib; {
-    description = "Virtual machine designed for extremely compact low-level audiovisual programs";
-    homepage = "https://github.com/viznut/IBNIZ";
-    license = licenses.zlib;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.dezgeg ];
-    mainProgram = "ibniz";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f218415ab6b6..74450648694a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -808,6 +808,7 @@ mapAliases {
 
   i3-gaps = i3; # Added 2023-01-03
   i3nator = throw "'i3nator' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  ibniz = throw "ibniz has been removed because it fails to compile and the source url is dead"; # Added 2025-04-07
   ib-tws = throw "ib-tws has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   ib-controller = throw "ib-controller has been removed from nixpkgs as it was broken"; # Added 2024-07-15
   icuReal = throw "icuReal has been removed from nixpkgs as a mistake"; # Added 2025-02-18
