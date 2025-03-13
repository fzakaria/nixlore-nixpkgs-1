From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] treewide: use hash instead of sha256 attribute for fetchHex and buildHex
Date: Thu, 13 Mar 2025 14:52:23 +0000
Message-ID: <389523.patch.64e07521ccd9@nixpkgs.nixlore.dev>
In-Reply-To: <389523@nixpkgs.nixlore.dev>
References: <389523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389523/commits/64e07521ccd99b88b7e879635fd47b5c0f612b54
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The changes to the pkgs/servers/mobilizon/mix.nix and
pkgs/servers/pleroma/mix.nix files were done with the help of:

  awk -F '"' '/sha256 =/{\
    gsub("sha256", "hash", $1);  \
    sprintf("nix-hash --to-sri --type ⣀ sha256 %s", $2)|getline hash; \
    print $1 "\"" hash "\"" $3; next \
    } \
    {print $0}'
---
 pkgs/by-name/ej/ejabberd/package.nix          |   4 +-
 pkgs/by-name/ej/ejabberd/rebar-deps.nix       |  54 +--
 pkgs/development/beam-modules/build-hex.nix   |   6 +-
 .../beam-modules/elvis-erlang/rebar-deps.nix  |  32 +-
 .../beam-modules/erlang-ls/rebar-deps.nix     |  44 +--
 pkgs/development/beam-modules/fetch-hex.nix   |   7 +-
 pkgs/development/beam-modules/pc/default.nix  |   2 +-
 .../beam-modules/rebar3-proper/default.nix    |   2 +-
 .../interpreters/lfe/generic-builder.nix      |   2 +-
 .../build-managers/rebar3/rebar-deps.nix      |   2 +-
 pkgs/servers/mobilizon/mix.nix                | 308 +++++++++---------
 pkgs/servers/pleroma/default.nix              |   6 +-
 pkgs/servers/pleroma/mix.nix                  | 292 ++++++++---------
 13 files changed, 382 insertions(+), 379 deletions(-)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index de16727c3bf6..9e4a8e2529af 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -57,7 +57,7 @@ let
     src = fetchHex {
       pkg = "provider_asn1";
       version = "0.3.0";
-      sha256 = "sha256-MuelWYZi01rBut8jM6a5alMZizPGZoBE/LveSRu/+wU=";
+      hash = "sha256-MuelWYZi01rBut8jM6a5alMZizPGZoBE/LveSRu/+wU=";
     };
     beamDeps = [ ];
   };
@@ -67,7 +67,7 @@ let
     src = fetchHex {
       pkg = "rebar3_hex";
       version = "7.0.7";
-      sha256 = "sha256-1S2igSwiInATUgULZ1E6e2dK6YI5gvRffHRfF1Gg5Ok=";
+      hash = "sha256-1S2igSwiInATUgULZ1E6e2dK6YI5gvRffHRfF1Gg5Ok=";
     };
     beamDeps = [ ];
   };
diff --git a/pkgs/by-name/ej/ejabberd/rebar-deps.nix b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
index 4fd3e6740b74..a79b4854323e 100644
--- a/pkgs/by-name/ej/ejabberd/rebar-deps.nix
+++ b/pkgs/by-name/ej/ejabberd/rebar-deps.nix
@@ -18,7 +18,7 @@ let
       src = fetchHex {
         pkg = "unicode_util_compat";
         version = "0.7.0";
-        sha256 = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
+        hash = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
       };
       beamDeps = [ ];
     };
@@ -28,7 +28,7 @@ let
       src = fetchHex {
         pkg = "jiffy";
         version = "1.1.2";
-        sha256 = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
+        hash = "sha256-u2G8Qqcgu9M8sJpBDki7eaYQEsdMuLPnXybZiEhc84E=";
       };
       beamDeps = [ ];
     };
@@ -38,7 +38,7 @@ let
       src = fetchHex {
         pkg = "base64url";
         version = "1.0.1";
-        sha256 = "sha256-+bOt1HMaAqmwQQOYtHWzPnVmppU2Ujemve4btEdxn1w=";
+        hash = "sha256-+bOt1HMaAqmwQQOYtHWzPnVmppU2Ujemve4btEdxn1w=";
       };
       beamDeps = [ ];
     };
@@ -48,7 +48,7 @@ let
       src = fetchHex {
         pkg = "yconf";
         version = "1.0.17";
-        sha256 = "sha256-3SiSkjJBRJpGzIRXuewPsUAwcAc1pYhZVWd8c1w0GiU=";
+        hash = "sha256-3SiSkjJBRJpGzIRXuewPsUAwcAc1pYhZVWd8c1w0GiU=";
       };
       beamDeps = [ fast_yaml ];
     };
@@ -58,7 +58,7 @@ let
       src = fetchHex {
         pkg = "xmpp";
         version = "1.9.1";
-        sha256 = "sha256-0rFDGvbkwaTIv5DK8MwRzesEe4MjuH6dfkgm1JEyddw=";
+        hash = "sha256-0rFDGvbkwaTIv5DK8MwRzesEe4MjuH6dfkgm1JEyddw=";
       };
       beamDeps = [
         ezlib
@@ -75,7 +75,7 @@ let
       src = fetchHex {
         pkg = "stun";
         version = "1.2.15";
-        sha256 = "sha256-9tilQaKf0T8s5li2dsDMZhJiuW4EW1Le8WRLdevA7e8=";
+        hash = "sha256-9tilQaKf0T8s5li2dsDMZhJiuW4EW1Le8WRLdevA7e8=";
       };
       beamDeps = [
         fast_tls
@@ -88,7 +88,7 @@ let
       src = fetchHex {
         pkg = "stringprep";
         version = "1.0.30";
-        sha256 = "sha256-9vybM4SgOHeDD4my84WAyvP0onRIpKMz1qjDl1wiC5o=";
+        hash = "sha256-9vybM4SgOHeDD4my84WAyvP0onRIpKMz1qjDl1wiC5o=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -98,7 +98,7 @@ let
       src = fetchHex {
         pkg = "sqlite3";
         version = "1.1.15";
-        sha256 = "sha256-PAuk4TMiwq1J3k4t3SgxE2at3lS+ro26nZ44iPadKFc=";
+        hash = "sha256-PAuk4TMiwq1J3k4t3SgxE2at3lS+ro26nZ44iPadKFc=";
       };
       beamDeps = [ ];
     };
@@ -108,7 +108,7 @@ let
       src = fetchHex {
         pkg = "pkix";
         version = "1.0.10";
-        sha256 = "sha256-4CFk+DCUyxJMQbGrKJiKYV1Uua3DhXXwDxmll6OsXQ4=";
+        hash = "sha256-4CFk+DCUyxJMQbGrKJiKYV1Uua3DhXXwDxmll6OsXQ4=";
       };
       beamDeps = [ ];
     };
@@ -118,7 +118,7 @@ let
       src = fetchHex {
         pkg = "p1_utils";
         version = "1.0.26";
-        sha256 = "sha256-0DeejBFWuYvWT4Epwd4CL8yk8v23SGznO/DtLDN2sEw=";
+        hash = "sha256-0DeejBFWuYvWT4Epwd4CL8yk8v23SGznO/DtLDN2sEw=";
       };
       beamDeps = [ ];
     };
@@ -128,7 +128,7 @@ let
       src = fetchHex {
         pkg = "p1_pgsql";
         version = "1.1.29";
-        sha256 = "sha256-pv9Y6LF0mT84ldo+piEan50MVNGm4ouzIdo7PNaLOME=";
+        hash = "sha256-pv9Y6LF0mT84ldo+piEan50MVNGm4ouzIdo7PNaLOME=";
       };
       beamDeps = [ xmpp ];
     };
@@ -138,7 +138,7 @@ let
       src = fetchHex {
         pkg = "p1_oauth2";
         version = "0.6.14";
-        sha256 = "sha256-H9OsR05Dci2dWofG34029pjth697uBy7tmNhRR2Zro8=";
+        hash = "sha256-H9OsR05Dci2dWofG34029pjth697uBy7tmNhRR2Zro8=";
       };
       beamDeps = [ ];
     };
@@ -148,7 +148,7 @@ let
       src = fetchHex {
         pkg = "p1_mysql";
         version = "1.0.25";
-        sha256 = "sha256-5hh/+ulbcmCY6I8+5vI0SsJZziwm4O5AOwX+7zQa5DQ=";
+        hash = "sha256-5hh/+ulbcmCY6I8+5vI0SsJZziwm4O5AOwX+7zQa5DQ=";
       };
       beamDeps = [ ];
     };
@@ -158,7 +158,7 @@ let
       src = fetchHex {
         pkg = "p1_acme";
         version = "1.0.25";
-        sha256 = "sha256-p7VbR0ld20+YoV5lRR7DrUP0Y3uVXHTNaV2Y5qZF0Iw=";
+        hash = "sha256-p7VbR0ld20+YoV5lRR7DrUP0Y3uVXHTNaV2Y5qZF0Iw=";
       };
       beamDeps = [
         base64url
@@ -174,7 +174,7 @@ let
       src = fetchHex {
         pkg = "mqtree";
         version = "1.0.17";
-        sha256 = "sha256-X+i3z4+8R4PQ/OuUZUrCu/MkKljNA5fSSd7YrgIb4qM=";
+        hash = "sha256-X+i3z4+8R4PQ/OuUZUrCu/MkKljNA5fSSd7YrgIb4qM=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -184,7 +184,7 @@ let
       src = fetchHex {
         pkg = "luerl";
         version = "1.2.3";
-        sha256 = "sha256-G0udDKXX0oDR0nh6al7p9aISZBtiv/kVVrqlOAXfOu0=";
+        hash = "sha256-G0udDKXX0oDR0nh6al7p9aISZBtiv/kVVrqlOAXfOu0=";
       };
       beamDeps = [ ];
     };
@@ -194,7 +194,7 @@ let
       src = fetchHex {
         pkg = "jose";
         version = "1.11.10";
-        sha256 = "sha256-DWzTb/i6F02ykUj8EStYQhhraKkM6fwrPsOv52WT5hQ=";
+        hash = "sha256-DWzTb/i6F02ykUj8EStYQhhraKkM6fwrPsOv52WT5hQ=";
       };
       beamDeps = [ ];
     };
@@ -204,7 +204,7 @@ let
       src = fetchHex {
         pkg = "idna";
         version = "6.1.1";
-        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
+        hash = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
       };
       beamDeps = [ unicode_util_compat ];
     };
@@ -214,7 +214,7 @@ let
       src = fetchHex {
         pkg = "fast_yaml";
         version = "1.0.37";
-        sha256 = "sha256-jehochv34hckFPfTFI7eDzySK0lkVc1iXdXEQpUVp2k=";
+        hash = "sha256-jehochv34hckFPfTFI7eDzySK0lkVc1iXdXEQpUVp2k=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -224,7 +224,7 @@ let
       src = fetchHex {
         pkg = "fast_xml";
         version = "1.1.55";
-        sha256 = "sha256-g/PiOngO1fVnzexzlT8GyVuDjXCdv6hrWamKjSPJn4U=";
+        hash = "sha256-g/PiOngO1fVnzexzlT8GyVuDjXCdv6hrWamKjSPJn4U=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -234,7 +234,7 @@ let
       src = fetchHex {
         pkg = "fast_tls";
         version = "1.1.22";
-        sha256 = "sha256-5ld5rvt6sVxHVSMP74B35ofSDMWjmEpZdPn2V+jiSFs=";
+        hash = "sha256-5ld5rvt6sVxHVSMP74B35ofSDMWjmEpZdPn2V+jiSFs=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -244,7 +244,7 @@ let
       src = fetchHex {
         pkg = "ezlib";
         version = "1.0.13";
-        sha256 = "sha256-nuYqs/jtVaD9EalWn8uORYaD+VV1QXJyGSsGnwkqv7s=";
+        hash = "sha256-nuYqs/jtVaD9EalWn8uORYaD+VV1QXJyGSsGnwkqv7s=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -254,7 +254,7 @@ let
       src = fetchHex {
         pkg = "esip";
         version = "1.0.56";
-        sha256 = "sha256-nvNmDO+TtiP3No3NXHn05wQ1hjGQnm3UZOM1N4gV2h8=";
+        hash = "sha256-nvNmDO+TtiP3No3NXHn05wQ1hjGQnm3UZOM1N4gV2h8=";
       };
       beamDeps = [
         fast_tls
@@ -268,7 +268,7 @@ let
       src = fetchHex {
         pkg = "eredis";
         version = "1.7.1";
-        sha256 = "sha256-fCtUxWb+1V/u8zQcp5sBAKY0j9PxYhhLftURjSWMPME=";
+        hash = "sha256-fCtUxWb+1V/u8zQcp5sBAKY0j9PxYhhLftURjSWMPME=";
       };
       beamDeps = [ ];
     };
@@ -278,7 +278,7 @@ let
       src = fetchHex {
         pkg = "epam";
         version = "1.0.14";
-        sha256 = "sha256-LzRJ5yiFpypsKoQ/VhrdD8L3DXoh9hRWkwpUdHPU2Yk=";
+        hash = "sha256-LzRJ5yiFpypsKoQ/VhrdD8L3DXoh9hRWkwpUdHPU2Yk=";
       };
       beamDeps = [ ];
     };
@@ -288,7 +288,7 @@ let
       src = fetchHex {
         pkg = "eimp";
         version = "1.0.23";
-        sha256 = "sha256-kHx4ACPLKJPk/Evb5qTwLDVZE4Yqxn8OzCZgXoFrYoo=";
+        hash = "sha256-kHx4ACPLKJPk/Evb5qTwLDVZE4Yqxn8OzCZgXoFrYoo=";
       };
       beamDeps = [ p1_utils ];
     };
@@ -298,7 +298,7 @@ let
       src = fetchHex {
         pkg = "cache_tab";
         version = "1.0.31";
-        sha256 = "sha256-hYK2CkoJskfvhjVbqeB/zp4R7cA0WndckXH5cccrY1E=";
+        hash = "sha256-hYK2CkoJskfvhjVbqeB/zp4R7cA0WndckXH5cccrY1E=";
       };
       beamDeps = [ p1_utils ];
     };
diff --git a/pkgs/development/beam-modules/build-hex.nix b/pkgs/development/beam-modules/build-hex.nix
index fa70b16ca659..038fa1bff2fd 100644
--- a/pkgs/development/beam-modules/build-hex.nix
+++ b/pkgs/development/beam-modules/build-hex.nix
@@ -7,7 +7,8 @@
 {
   name,
   version,
-  sha256,
+  hash ? "",
+  sha256 ? "",
   builder ? buildRebar3,
   hexPkg ? name,
   ...
@@ -22,8 +23,7 @@ let
 
         src = fetchHex {
           pkg = hexPkg;
-          inherit version;
-          inherit sha256;
+          inherit version hash sha256;
         };
       }
     );
diff --git a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
index 7b54b5231b90..b1998932a29b 100644
--- a/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
+++ b/pkgs/development/beam-modules/elvis-erlang/rebar-deps.nix
@@ -18,7 +18,7 @@ let
       src = fetchHex {
         pkg = "unicode_util_compat";
         version = "0.7.0";
-        sha256 = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
+        hash = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
       };
       beamDeps = [ ];
     };
@@ -28,7 +28,7 @@ let
       src = fetchHex {
         pkg = "ssl_verify_fun";
         version = "1.1.7";
-        sha256 = "sha256-/kwZDo83QB0wFnyMQF7aGUafNFd5h8dt3mE+g4u8Z/g=";
+        hash = "sha256-/kwZDo83QB0wFnyMQF7aGUafNFd5h8dt3mE+g4u8Z/g=";
       };
       beamDeps = [ ];
     };
@@ -38,7 +38,7 @@ let
       src = fetchHex {
         pkg = "parse_trans";
         version = "3.4.2";
-        sha256 = "sha256-TCU0feO3w1cy0y5pq0PRzu4L6uPzs63htZy9PdIk2co=";
+        hash = "sha256-TCU0feO3w1cy0y5pq0PRzu4L6uPzs63htZy9PdIk2co=";
       };
       beamDeps = [ ];
     };
@@ -48,7 +48,7 @@ let
       src = fetchHex {
         pkg = "mimerl";
         version = "1.3.0";
-        sha256 = "sha256-oeFaUNGIchfelfC5sHk+MoU/fCWKXNInZQiJs4g5/p0=";
+        hash = "sha256-oeFaUNGIchfelfC5sHk+MoU/fCWKXNInZQiJs4g5/p0=";
       };
       beamDeps = [ ];
     };
@@ -58,7 +58,7 @@ let
       src = fetchHex {
         pkg = "metrics";
         version = "1.0.1";
-        sha256 = "sha256-abCa3dxPdKQHFq5U0UD5O+sPuJeNhjbq3tDDG28JnxY=";
+        hash = "sha256-abCa3dxPdKQHFq5U0UD5O+sPuJeNhjbq3tDDG28JnxY=";
       };
       beamDeps = [ ];
     };
@@ -68,7 +68,7 @@ let
       src = fetchHex {
         pkg = "idna";
         version = "6.1.1";
-        sha256 = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
+        hash = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
       };
       beamDeps = [ unicode_util_compat ];
     };
@@ -78,7 +78,7 @@ let
       src = fetchHex {
         pkg = "certifi";
         version = "2.13.0";
-        sha256 = "sha256-jz2VM6DwYHCv39XVlrMuIcZYBmekkokYUbDic3vFB6E=";
+        hash = "sha256-jz2VM6DwYHCv39XVlrMuIcZYBmekkokYUbDic3vFB6E=";
       };
       beamDeps = [ ];
     };
@@ -88,7 +88,7 @@ let
       src = fetchHex {
         pkg = "zipper";
         version = "1.0.1";
-        sha256 = "sha256-ah/T4fDMHR31ZCyaDOIXgDZBGwpclkKFHR2idr1zfC0=";
+        hash = "sha256-ah/T4fDMHR31ZCyaDOIXgDZBGwpclkKFHR2idr1zfC0=";
       };
       beamDeps = [ ];
     };
@@ -98,7 +98,7 @@ let
       src = fetchHex {
         pkg = "lager";
         version = "3.9.1";
-        sha256 = "sha256-P1m6daBKmeXxi/kcifRtzlNvg8bLQV/ibm51pivvN9w=";
+        hash = "sha256-P1m6daBKmeXxi/kcifRtzlNvg8bLQV/ibm51pivvN9w=";
       };
       beamDeps = [ goldrush ];
     };
@@ -108,7 +108,7 @@ let
       src = fetchHex {
         pkg = "katana_code";
         version = "2.1.0";
-        sha256 = "sha256-rju6yhh1EViPaWlan/IiUcssxnL9zMGAKJd5vdJRde8=";
+        hash = "sha256-rju6yhh1EViPaWlan/IiUcssxnL9zMGAKJd5vdJRde8=";
       };
       beamDeps = [ ];
     };
@@ -118,7 +118,7 @@ let
       src = fetchHex {
         pkg = "jsx";
         version = "2.10.0";
-        sha256 = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
+        hash = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
       };
       beamDeps = [ ];
     };
@@ -128,7 +128,7 @@ let
       src = fetchHex {
         pkg = "hackney";
         version = "1.17.1";
-        sha256 = "sha256-0sup48gQOtAyBiPp8cM+jTeKFeqr4u6K5EGJjz01oYw=";
+        hash = "sha256-0sup48gQOtAyBiPp8cM+jTeKFeqr4u6K5EGJjz01oYw=";
       };
       beamDeps = [
         certifi
@@ -146,7 +146,7 @@ let
       src = fetchHex {
         pkg = "goldrush";
         version = "0.1.9";
-        sha256 = "sha256-mctBKM/8syJ1geXU2APVQT+mQ/TrllI/d9nmk32ZTOs=";
+        hash = "sha256-mctBKM/8syJ1geXU2APVQT+mQ/TrllI/d9nmk32ZTOs=";
       };
       beamDeps = [ ];
     };
@@ -156,7 +156,7 @@ let
       src = fetchHex {
         pkg = "getopt";
         version = "1.0.2";
-        sha256 = "sha256-oAKa6kMi+4KmH2h2ptnGbcmHi2y2H6oT3zGHOE/U6iY=";
+        hash = "sha256-oAKa6kMi+4KmH2h2ptnGbcmHi2y2H6oT3zGHOE/U6iY=";
       };
       beamDeps = [ ];
     };
@@ -166,7 +166,7 @@ let
       src = fetchHex {
         pkg = "elvis_core";
         version = "3.2.3";
-        sha256 = "sha256-oPDWgczZNVoWXDWXNnVVHxAhaHz5kvFcW/9mtmZO3gQ=";
+        hash = "sha256-oPDWgczZNVoWXDWXNnVVHxAhaHz5kvFcW/9mtmZO3gQ=";
       };
       beamDeps = [
         katana_code
@@ -179,7 +179,7 @@ let
       src = fetchHex {
         pkg = "egithub";
         version = "0.7.0";
-        sha256 = "sha256-4AnOEe/YAI0PntWdnEiOPpq+MCoPLNbWY+TMJnVvzEw=";
+        hash = "sha256-4AnOEe/YAI0PntWdnEiOPpq+MCoPLNbWY+TMJnVvzEw=";
       };
       beamDeps = [
         goldrush
diff --git a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
index b468a39edcd7..1d20bc8db0e8 100644
--- a/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
+++ b/pkgs/development/beam-modules/erlang-ls/rebar-deps.nix
@@ -18,7 +18,7 @@ let
       src = fetchHex {
         pkg = "getopt";
         version = "1.0.1";
-        sha256 = "sha256-U+Grg7nOtlyWctPno1uAkum9ybPugHIUcaFhwQxZlZw=";
+        hash = "sha256-U+Grg7nOtlyWctPno1uAkum9ybPugHIUcaFhwQxZlZw=";
       };
       beamDeps = [ ];
     };
@@ -28,7 +28,7 @@ let
       src = fetchHex {
         pkg = "zipper";
         version = "1.0.1";
-        sha256 = "sha256-ah/T4fDMHR31ZCyaDOIXgDZBGwpclkKFHR2idr1zfC0=";
+        hash = "sha256-ah/T4fDMHR31ZCyaDOIXgDZBGwpclkKFHR2idr1zfC0=";
       };
       beamDeps = [ ];
     };
@@ -38,7 +38,7 @@ let
       src = fetchHex {
         pkg = "quickrand";
         version = "2.0.7";
-        sha256 = "sha256-uKy/iaIkvCF8MHDKi+vG6yNtvn+XZ5k7J0CE6gRNNfA=";
+        hash = "sha256-uKy/iaIkvCF8MHDKi+vG6yNtvn+XZ5k7J0CE6gRNNfA=";
       };
       beamDeps = [ ];
     };
@@ -48,7 +48,7 @@ let
       src = fetchHex {
         pkg = "providers";
         version = "1.8.1";
-        sha256 = "sha256-5FdFrenEdqmkaeoIQOQYqxk2DcRPAaIzME4RikRIa6A=";
+        hash = "sha256-5FdFrenEdqmkaeoIQOQYqxk2DcRPAaIzME4RikRIa6A=";
       };
       beamDeps = [ getopt ];
     };
@@ -58,7 +58,7 @@ let
       src = fetchHex {
         pkg = "katana_code";
         version = "2.1.1";
-        sha256 = "sha256-BoDzNSW5qILm9NMCJRixXEb2SL17Db6GkAmA/hwpFAQ=";
+        hash = "sha256-BoDzNSW5qILm9NMCJRixXEb2SL17Db6GkAmA/hwpFAQ=";
       };
       beamDeps = [ ];
     };
@@ -68,7 +68,7 @@ let
       src = fetchHex {
         pkg = "bucs";
         version = "1.0.16";
-        sha256 = "sha256-/2pccqUArXrsHuO6FkrjxFDq3uiYsNFR4frKGKyNDWI=";
+        hash = "sha256-/2pccqUArXrsHuO6FkrjxFDq3uiYsNFR4frKGKyNDWI=";
       };
       beamDeps = [ ];
     };
@@ -79,7 +79,7 @@ let
         owner = "erlang-ls";
         repo = "yamerl";
         rev = "9a9f7a2e84554992f2e8e08a8060bfe97776a5b7";
-        sha256 = "1gb44v27paxwxm443m5f554wiziqi2kd300hgjjdg6fyvy3mvhss";
+        hash = "sha256-WsNdh9/emdekfBCA0aaIOP7ISSmu1EFI7byre8QmZL0=";
       };
       beamDeps = [ ];
     };
@@ -89,7 +89,7 @@ let
       src = fetchHex {
         pkg = "uuid_erl";
         version = "2.0.1";
-        sha256 = "sha256-q1fKzNUfFwAR5fREzoZfhLQWBeSDqe/MRowa+uyHVTs=";
+        hash = "sha256-q1fKzNUfFwAR5fREzoZfhLQWBeSDqe/MRowa+uyHVTs=";
       };
       beamDeps = [ quickrand ];
     };
@@ -99,7 +99,7 @@ let
       src = fetchHex {
         pkg = "tdiff";
         version = "0.1.2";
-        sha256 = "sha256-4MLhaPmSUqWIl2jVyPHmUQoYRZLUz6BrIneKGNM9eHU=";
+        hash = "sha256-4MLhaPmSUqWIl2jVyPHmUQoYRZLUz6BrIneKGNM9eHU=";
       };
       beamDeps = [ ];
     };
@@ -109,7 +109,7 @@ let
       src = fetchHex {
         pkg = "redbug";
         version = "2.0.6";
-        sha256 = "sha256-qtlJhnH0q5HqylCZ/oWmFhgVimNuYoaJLE989K8XHQQ=";
+        hash = "sha256-qtlJhnH0q5HqylCZ/oWmFhgVimNuYoaJLE989K8XHQQ=";
       };
       beamDeps = [ ];
     };
@@ -119,7 +119,7 @@ let
       src = fetchHex {
         pkg = "rebar3_format";
         version = "0.8.2";
-        sha256 = "sha256-yo/ydjjCFpWT0USdrL6IlWNBk+0zNOkGtU/JfwgfUhM=";
+        hash = "sha256-yo/ydjjCFpWT0USdrL6IlWNBk+0zNOkGtU/JfwgfUhM=";
       };
       beamDeps = [ katana_code ];
     };
@@ -129,7 +129,7 @@ let
       src = fetchHex {
         pkg = "json_polyfill";
         version = "0.1.4";
-        sha256 = "sha256-SMOX7iVH+kWe3gGjDsDoVxer7TAQhnpj7qrF8gMnQwM=";
+        hash = "sha256-SMOX7iVH+kWe3gGjDsDoVxer7TAQhnpj7qrF8gMnQwM=";
       };
       beamDeps = [ ];
     };
@@ -139,7 +139,7 @@ let
       src = fetchHex {
         pkg = "jsx";
         version = "2.10.0";
-        sha256 = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
+        hash = "sha256-moPjcEgHKYAWlo21Bvn60PAn3jdUbrg4s64QZMOgrWI=";
       };
       beamDeps = [ ];
     };
@@ -150,7 +150,7 @@ let
         owner = "josefs";
         repo = "gradualizer";
         rev = "3021d29d82741399d131e3be38d2a8db79d146d4";
-        sha256 = "052f8x9x93yy00pbkl1745ffnwj3blcm39j12i4k166y1zbnwy00";
+        hash = "sha256-AHhu1w/emDBJFEGmURldQ3LrXCEn0LkuAN6P1FNHThQ=";
       };
       beamDeps = [ ];
     };
@@ -160,7 +160,7 @@ let
       src = fetchHex {
         pkg = "erlfmt";
         version = "1.5.0";
-        sha256 = "sha256-OTOkDPvnkK2U5bZQs2iB3nBFYxkmPBR5tVbpr9vYDHU=";
+        hash = "sha256-OTOkDPvnkK2U5bZQs2iB3nBFYxkmPBR5tVbpr9vYDHU=";
       };
       beamDeps = [ ];
     };
@@ -170,7 +170,7 @@ let
       src = fetchHex {
         pkg = "ephemeral";
         version = "2.0.4";
-        sha256 = "sha256-Syk9gPdfnEV1/0ucjoiaVoAvQLAYv1fnTxlkTv7myFA=";
+        hash = "sha256-Syk9gPdfnEV1/0ucjoiaVoAvQLAYv1fnTxlkTv7myFA=";
       };
       beamDeps = [ bucs ];
     };
@@ -180,7 +180,7 @@ let
       src = fetchHex {
         pkg = "elvis_core";
         version = "3.2.5";
-        sha256 = "sha256-NNkhjwuAclEZA79sy/WesXZd7Pxz/MaDO6XIlZ2384M=";
+        hash = "sha256-NNkhjwuAclEZA79sy/WesXZd7Pxz/MaDO6XIlZ2384M=";
       };
       beamDeps = [
         katana_code
@@ -193,7 +193,7 @@ let
       src = fetchHex {
         pkg = "docsh";
         version = "0.7.2";
-        sha256 = "sha256-Tn20YbsHVA0rw9NmuFE/AZdxLQSVu4V0TzZ9OBUHYTQ=";
+        hash = "sha256-Tn20YbsHVA0rw9NmuFE/AZdxLQSVu4V0TzZ9OBUHYTQ=";
       };
       beamDeps = [ providers ];
     };
@@ -203,7 +203,7 @@ let
       src = fetchHex {
         pkg = "proper_contrib";
         version = "0.2.0";
-        sha256 = "sha256-jFRRL1zr9JKaG1eqMDfcKk2xe93uOrXUenB14icVCBU=";
+        hash = "sha256-jFRRL1zr9JKaG1eqMDfcKk2xe93uOrXUenB14icVCBU=";
       };
       beamDeps = [ proper ];
     };
@@ -213,7 +213,7 @@ let
       src = fetchHex {
         pkg = "proper";
         version = "1.3.0";
-        sha256 = "sha256-SqGS/M3dA/2+UP72IL6dTS+SY1tU9V+4OuwYWZRAPLw=";
+        hash = "sha256-SqGS/M3dA/2+UP72IL6dTS+SY1tU9V+4OuwYWZRAPLw=";
       };
       beamDeps = [ ];
     };
@@ -223,7 +223,7 @@ let
       src = fetchHex {
         pkg = "meck";
         version = "0.9.0";
-        sha256 = "sha256-+BPpDdC4myUWoCAaNV6EsavHi1dRqgy/ZpqdhagQrGM=";
+        hash = "sha256-+BPpDdC4myUWoCAaNV6EsavHi1dRqgy/ZpqdhagQrGM=";
       };
       beamDeps = [ ];
     };
@@ -233,7 +233,7 @@ let
       src = fetchHex {
         pkg = "coveralls";
         version = "2.2.0";
-        sha256 = "sha256-zVTbCqjGS1OSgBicVhns7hOkaiiw8ct3RUTdzBZiBKM=";
+        hash = "sha256-zVTbCqjGS1OSgBicVhns7hOkaiiw8ct3RUTdzBZiBKM=";
       };
       beamDeps = [ jsx ];
     };
diff --git a/pkgs/development/beam-modules/fetch-hex.nix b/pkgs/development/beam-modules/fetch-hex.nix
index 8b8024a31b2b..3617094dacf7 100644
--- a/pkgs/development/beam-modules/fetch-hex.nix
+++ b/pkgs/development/beam-modules/fetch-hex.nix
@@ -7,9 +7,12 @@
 {
   pkg,
   version,
-  sha256,
+  hash ? "",
+  sha256 ? "",
   meta ? { },
 }:
+assert (hash == "") -> (sha256 != "");
+assert lib.warnIf (sha256 != "") "Use of sha256 is being deprecated in favor of hash" true;
 
 stdenv.mkDerivation ({
   pname = pkg;
@@ -20,7 +23,7 @@ stdenv.mkDerivation ({
 
   src = fetchurl {
     url = "https://repo.hex.pm/tarballs/${pkg}-${version}.tar";
-    inherit sha256;
+    inherit hash sha256;
   };
 
   unpackCmd = ''
diff --git a/pkgs/development/beam-modules/pc/default.nix b/pkgs/development/beam-modules/pc/default.nix
index 4f15fdfd4380..6fd7c276294a 100644
--- a/pkgs/development/beam-modules/pc/default.nix
+++ b/pkgs/development/beam-modules/pc/default.nix
@@ -3,7 +3,7 @@
 buildHex {
   name = "pc";
   version = "1.15.0";
-  sha256 = "sha256-TA+tT2Q3yuNT1RfaIY/ng0e4/6RLmBeIdJTKquVFlbM=";
+  hash = "sha256-TA+tT2Q3yuNT1RfaIY/ng0e4/6RLmBeIdJTKquVFlbM=";
 
   meta = {
     description = "Rebar3 port compiler for native code";
diff --git a/pkgs/development/beam-modules/rebar3-proper/default.nix b/pkgs/development/beam-modules/rebar3-proper/default.nix
index 2955beeeb5b5..600acbb5cab2 100644
--- a/pkgs/development/beam-modules/rebar3-proper/default.nix
+++ b/pkgs/development/beam-modules/rebar3-proper/default.nix
@@ -3,7 +3,7 @@
 buildHex {
   name = "rebar3_proper";
   version = "0.12.1";
-  sha256 = "1f174fb6h2071wr7qbw9aqqvnglzsjlylmyi8215fhrmi38w94b6";
+  hash = "sha256-ZpHE0Yg1Q1eCQNFX6qnUnz67MVaJL3wyDwcIaJYjJ7g=";
 
   meta = {
     description = "rebar3 proper plugin";
diff --git a/pkgs/development/interpreters/lfe/generic-builder.nix b/pkgs/development/interpreters/lfe/generic-builder.nix
index a8bf4bc2faaa..c72dc68700ae 100644
--- a/pkgs/development/interpreters/lfe/generic-builder.nix
+++ b/pkgs/development/interpreters/lfe/generic-builder.nix
@@ -41,7 +41,7 @@ let
     name = "proper";
     version = "1.4.0";
 
-    sha256 = "sha256-GChYQhhb0z772pfRNKXLWgiEOE2zYRn+4OPPpIhWjLs=";
+    hash = "sha256-GChYQhhb0z772pfRNKXLWgiEOE2zYRn+4OPPpIhWjLs=";
   };
 
 in
diff --git a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
index 18fa145d4295..255d13160113 100644
--- a/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
+++ b/pkgs/development/tools/build-managers/rebar3/rebar-deps.nix
@@ -18,7 +18,7 @@ let
       src = fetchHex {
         pkg = "meck";
         version = "0.8.13";
-        sha256 = "sha256-008BPBVttRrVfMVWiRuXIOahwd9f4uFa+ZnITWzr6xo=";
+        hash = "sha256-008BPBVttRrVfMVWiRuXIOahwd9f4uFa+ZnITWzr6xo=";
       };
       beamDeps = [ ];
     };
diff --git a/pkgs/servers/mobilizon/mix.nix b/pkgs/servers/mobilizon/mix.nix
index 2df0969e9094..46592fe4228c 100644
--- a/pkgs/servers/mobilizon/mix.nix
+++ b/pkgs/servers/mobilizon/mix.nix
@@ -22,7 +22,7 @@ let
         src = fetchHex {
           pkg = "absinthe";
           version = "${version}";
-          sha256 = "e7626951ca5eec627da960615b51009f3a774765406ff02722b1d818f17e5778";
+          hash = "sha256-52JpUcpe7GJ9qWBhW1EAnzp3R2VAb/AnIrHYGPF+V3g=";
         };
 
         beamDeps = [
@@ -40,7 +40,7 @@ let
         src = fetchHex {
           pkg = "absinthe_phoenix";
           version = "${version}";
-          sha256 = "d36918925c380dc7d2ed7d039c9a3b4182ec36723f7417a68745ade5aab22f8d";
+          hash = "sha256-02kYklw4DcfS7X0DnJo7QYLsNnI/dBemh0Wt5aqyL40=";
         };
 
         beamDeps = [
@@ -60,7 +60,7 @@ let
         src = fetchHex {
           pkg = "absinthe_plug";
           version = "${version}";
-          sha256 = "bbb04176647b735828861e7b2705465e53e2cf54ccf5a73ddd1ebd855f996e5a";
+          hash = "sha256-u7BBdmR7c1gohh57JwVGXlPiz1TM9ac93R69hV+Zblo=";
         };
 
         beamDeps = [
@@ -76,7 +76,7 @@ let
         src = fetchHex {
           pkg = "argon2_elixir";
           version = "${version}";
-          sha256 = "f9da27cf060c9ea61b1bd47837a28d7e48a8f6fa13a745e252556c14f9132c7f";
+          hash = "sha256-+donzwYMnqYbG9R4N6KNfkio9voTp0XiUlVsFPkTLH8=";
         };
 
         beamDeps = [
@@ -92,7 +92,7 @@ let
         src = fetchHex {
           pkg = "atomex";
           version = "${version}";
-          sha256 = "6248891b5fcab8503982e090eedeeadb757a6311c2ef2e2998b874f7d319ab3f";
+          hash = "sha256-YkiJG1/KuFA5guCQ7t7q23V6YxHC7y4pmLh099MZqz8=";
         };
 
         beamDeps = [ xml_builder ];
@@ -105,7 +105,7 @@ let
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "3e29150245a9b5f56944434e5240966e75c917dad248f689ab589b32187a81af";
+          hash = "sha256-PikVAkWptfVpRENOUkCWbnXJF9rSSPaJq1ibMhh6ga8=";
         };
 
         beamDeps = [
@@ -124,7 +124,7 @@ let
         src = fetchHex {
           pkg = "bunt";
           version = "${version}";
-          sha256 = "dc5f86aa08a5f6fa6b8096f0735c4e76d54ae5c9fa2c143e5a1fc7c1cd9bb6b5";
+          hash = "sha256-3F+Gqgil9vprgJbwc1xOdtVK5cn6LBQ+Wh/Hwc2btrU=";
         };
 
         beamDeps = [ ];
@@ -137,7 +137,7 @@ let
         src = fetchHex {
           pkg = "cachex";
           version = "${version}";
-          sha256 = "ebf24e373883bc8e0c8d894a63bbe102ae13d918f790121f5cfe6e485cc8e2e2";
+          hash = "sha256-6/JONziDvI4MjYlKY7vhAq4T2Rj3kBIfXP5uSFzI4uI=";
         };
 
         beamDeps = [
@@ -155,7 +155,7 @@ let
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "8d7c597c3e4a64c395980882d4bca3cebb8d74197c590dc272cfd3b6a6310578";
+          hash = "sha256-jXxZfD5KZMOVmAiC1LyjzruNdBl8WQ3Ccs/TtqYxBXg=";
         };
 
         beamDeps = [ ];
@@ -168,7 +168,7 @@ let
         src = fetchHex {
           pkg = "certifi";
           version = "${version}";
-          sha256 = "ee68d85df22e554040cdb4be100f33873ac6051387baf6a8f6ce82272340ff1c";
+          hash = "sha256-7mjYXfIuVUBAzbS+EA8zhzrGBROHuvao9s6CJyNA/xw=";
         };
 
         beamDeps = [ ];
@@ -181,7 +181,7 @@ let
         src = fetchHex {
           pkg = "cldr_utils";
           version = "${version}";
-          sha256 = "3362b838836a9f0fa309de09a7127e36e67310e797d556db92f71b548832c7cf";
+          hash = "sha256-M2K4OINqnw+jCd4JpxJ+NuZzEOeX1VbbkvcbVIgyx88=";
         };
 
         beamDeps = [
@@ -198,7 +198,7 @@ let
         src = fetchHex {
           pkg = "codepagex";
           version = "${version}";
-          sha256 = "1521461097dde281edf084062f525a4edc6a5e49f4fd1f5ec41c9c4955d5bd59";
+          hash = "sha256-FSFGEJfd4oHt8IQGL1JaTtxqXkn0/R9exBycSVXVvVk=";
         };
 
         beamDeps = [ ];
@@ -211,7 +211,7 @@ let
         src = fetchHex {
           pkg = "combine";
           version = "${version}";
-          sha256 = "1b1dbc1790073076580d0d1d64e42eae2366583e7aecd455d1215b0d16f2451b";
+          hash = "sha256-Gx28F5AHMHZYDQ0dZOQuriNmWD567NRV0SFbDRbyRRs=";
         };
 
         beamDeps = [ ];
@@ -224,7 +224,7 @@ let
         src = fetchHex {
           pkg = "comeonin";
           version = "${version}";
-          sha256 = "796393a9e50d01999d56b7b8420ab0481a7538d0caf80919da493b4a6e51faf1";
+          hash = "sha256-eWOTqeUNAZmdVre4QgqwSBp1ONDK+AkZ2kk7Sm5R+vE=";
         };
 
         beamDeps = [ ];
@@ -237,7 +237,7 @@ let
         src = fetchHex {
           pkg = "cors_plug";
           version = "${version}";
-          sha256 = "3f2d759e8c272ed3835fab2ef11b46bddab8c1ab9528167bd463b6452edf830d";
+          hash = "sha256-Py11nownLtODX6su8RtGvdq4wauVKBZ71GO2RS7fgw0=";
         };
 
         beamDeps = [ plug ];
@@ -250,7 +250,7 @@ let
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "f799e9b5cd1891577d8c773d245668aa74a2fcd15eb277f51a0131690ebfb3fd";
+          hash = "sha256-95nptc0YkVd9jHc9JFZoqnSi/NFesnf1GgExaQ6/s/0=";
         };
 
         beamDeps = [
@@ -267,7 +267,7 @@ let
         src = fetchHex {
           pkg = "credo_code_climate";
           version = "${version}";
-          sha256 = "75529fe38056f4e229821d604758282838b8397c82e2c12e409fda16b16821ca";
+          hash = "sha256-dVKf44BW9OIpgh1gR1goKDi4OXyC4sEuQJ/aFrFoIco=";
         };
 
         beamDeps = [
@@ -283,7 +283,7 @@ let
         src = fetchHex {
           pkg = "dataloader";
           version = "${version}";
-          sha256 = "09d61781b76ce216e395cdbc883ff00d00f46a503e215c22722dba82507dfef0";
+          hash = "sha256-CdYXgbds4hbjlc28iD/wDQD0alA+IVwici26glB9/vA=";
         };
 
         beamDeps = [
@@ -299,7 +299,7 @@ let
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "c2f992d15725e721ec7fbc1189d4ecdb8afef76648c746a8e1cad35e3b8a35f3";
+          hash = "sha256-wvmS0Vcl5yHsf7wRidTs24r+92ZIx0ao4crTXjuKNfM=";
         };
 
         beamDeps = [ telemetry ];
@@ -312,7 +312,7 @@ let
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "53cfe5f497ed0e7771ae1a475575603d77425099ba5faef9394932b35020ffcc";
+          hash = "sha256-U8/l9JftDndxrhpHVXVgPXdCUJm6X675OUkys1Ag/8w=";
         };
 
         beamDeps = [ ];
@@ -325,7 +325,7 @@ let
         src = fetchHex {
           pkg = "dialyxir";
           version = "${version}";
-          sha256 = "bf2cfb75cd5c5006bec30141b131663299c661a864ec7fbbc72dfa557487a986";
+          hash = "sha256-vyz7dc1cUAa+wwFBsTFmMpnGYahk7H+7xy36VXSHqYY=";
         };
 
         beamDeps = [ erlex ];
@@ -338,7 +338,7 @@ let
         src = fetchHex {
           pkg = "digital_token";
           version = "${version}";
-          sha256 = "2455d626e7c61a128b02a4a8caddb092548c3eb613ac6f6a85e4cbb6caddc4d1";
+          hash = "sha256-JFXWJufGGhKLAqSoyt2wklSMPrYTrG9qheTLtsrdxNE=";
         };
 
         beamDeps = [
@@ -354,7 +354,7 @@ let
         src = fetchHex {
           pkg = "doctor";
           version = "${version}";
-          sha256 = "a227831daa79784eb24cdeedfa403c46a4cb7d0eab0e31232ec654314447e4e0";
+          hash = "sha256-oieDHap5eE6yTN7t+kA8RqTLfQ6rDjEjLsZUMURH5OA=";
         };
 
         beamDeps = [ decimal ];
@@ -367,7 +367,7 @@ let
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "06553a88d1f1846da9ef066b87b57c6f605552cfbe40d20bd8d59cc6bde41944";
+          hash = "sha256-BlU6iNHxhG2p7wZrh7V8b2BVUs++QNIL2NWcxr3kGUQ=";
         };
 
         beamDeps = [ ];
@@ -380,7 +380,7 @@ let
         src = fetchHex {
           pkg = "eblurhash";
           version = "${version}";
-          sha256 = "8c20ca00904de023a835a9dcb7b7762fed32264c85a80c3cafa85288e405044c";
+          hash = "sha256-jCDKAJBN4COoNanct7d2L+0yJkyFqAw8r6hSiOQFBEw=";
         };
 
         beamDeps = [ ];
@@ -393,7 +393,7 @@ let
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "ebd3d3772cd0dfcd8d772659e41ed527c28b2a8bde4b00fe03e0463da0f1983b";
+          hash = "sha256-69PTdyzQ382NdyZZ5B7VJ8KLKoveSwD+A+BGPaDxmDs=";
         };
 
         beamDeps = [
@@ -410,7 +410,7 @@ let
         src = fetchHex {
           pkg = "ecto_autoslug_field";
           version = "${version}";
-          sha256 = "b6ddd614805263e24b5c169532c934440d0289181cce873061fca3a8e92fd9ff";
+          hash = "sha256-tt3WFIBSY+JLXBaVMsk0RA0CiRgczocwYfyjqOkv2f8=";
         };
 
         beamDeps = [
@@ -426,7 +426,7 @@ let
         src = fetchHex {
           pkg = "ecto_dev_logger";
           version = "${version}";
-          sha256 = "a55e58bad5d5c9b8ef2a3c3347dbdf7efa880a5371cf1457e44b41f489a43927";
+          hash = "sha256-pV5YutXVybjvKjwzR9vffvqIClNxzxRX5EtB9ImkOSc=";
         };
 
         beamDeps = [
@@ -442,7 +442,7 @@ let
         src = fetchHex {
           pkg = "ecto_enum";
           version = "${version}";
-          sha256 = "8fb55c087181c2b15eee406519dc22578fa60dd82c088be376d0010172764ee4";
+          hash = "sha256-j7VcCHGBwrFe7kBlGdwiV4+mDdgsCIvjdtABAXJ2TuQ=";
         };
 
         beamDeps = [
@@ -459,7 +459,7 @@ let
         src = fetchHex {
           pkg = "ecto_shortuuid";
           version = "${version}";
-          sha256 = "b92e3b71e86be92f5a7ef6f3de170e7864454e630f7b01dd930414baf38efb65";
+          hash = "sha256-uS47cehr6S9afvbz3hcOeGRFTmMPewHdkwQUuvOO+2U=";
         };
 
         beamDeps = [
@@ -475,7 +475,7 @@ let
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "ce14063ab3514424276e7e360108ad6c2308f6d88164a076aac8a387e1fea634";
+          hash = "sha256-zhQGOrNRRCQnbn42AQitbCMI9tiBZKB2qsijh+H+pjQ=";
         };
 
         beamDeps = [
@@ -493,7 +493,7 @@ let
         src = fetchHex {
           pkg = "elixir_feed_parser";
           version = "${version}";
-          sha256 = "2d3c62fe7b396ee3b73d7160bc8fadbd78bfe9597c98c7d79b3f1038d9cba28f";
+          hash = "sha256-LTxi/ns5buO3PXFgvI+tvXi/6Vl8mMfXmz8QONnLoo8=";
         };
 
         beamDeps = [ timex ];
@@ -506,7 +506,7 @@ let
         src = fetchHex {
           pkg = "elixir_make";
           version = "${version}";
-          sha256 = "7a71945b913d37ea89b06966e1342c85cfe549b15e6d6d081e8081c493062c07";
+          hash = "sha256-enGUW5E9N+qJsGlm4TQshc/lSbFebW0IHoCBxJMGLAc=";
         };
 
         beamDeps = [
@@ -522,7 +522,7 @@ let
         src = fetchHex {
           pkg = "erlex";
           version = "${version}";
-          sha256 = "2ed2e25711feb44d52b17d2780eabf998452f6efda104877a3881c2f8c0c0c75";
+          hash = "sha256-LtLiVxH+tE1SsX0ngOq/mYRS9u/aEEh3o4gcL4wMDHU=";
         };
 
         beamDeps = [ ];
@@ -535,7 +535,7 @@ let
         src = fetchHex {
           pkg = "erlport";
           version = "${version}";
-          sha256 = "8eb136ccaf3948d329b8d1c3278ad2e17e2a7319801bc4cc2da6db278204eee4";
+          hash = "sha256-jrE2zK85SNMpuNHDJ4rS4X4qcxmAG8TMLabbJ4IE7uQ=";
         };
 
         beamDeps = [ ];
@@ -548,7 +548,7 @@ let
         src = fetchHex {
           pkg = "eternal";
           version = "${version}";
-          sha256 = "2c9fe32b9c3726703ba5e1d43a1d255a4f3f2d8f8f9bc19f094c7cb1a7a9e782";
+          hash = "sha256-LJ/jK5w3JnA7peHUOh0lWk8/LY+Pm8GfCUx8saep54I=";
         };
 
         beamDeps = [ ];
@@ -561,7 +561,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr";
           version = "${version}";
-          sha256 = "74ad5ddff791112ce4156382e171a5f5d3766af9d5c4675e0571f081fe136479";
+          hash = "sha256-dK1d3/eRESzkFWOC4XGl9dN2avnVxGdeBXHwgf4TZHk=";
         };
 
         beamDeps = [
@@ -580,7 +580,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_calendars";
           version = "${version}";
-          sha256 = "06d2407e699032d5cdc515593b7ce7869f10ce28e98a4ed68d9b21e5001036d4";
+          hash = "sha256-BtJAfmmQMtXNxRVZO3znhp8Qzijpik7WjZsh5QAQNtQ=";
         };
 
         beamDeps = [
@@ -597,7 +597,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_currencies";
           version = "${version}";
-          sha256 = "31df8bd37688340f8819bdd770eb17d659652078d34db632b85d4a32864d6a25";
+          hash = "sha256-Md+L03aINA+IGb3XcOsX1lllIHjTTbYyuF1KMoZNaiU=";
         };
 
         beamDeps = [
@@ -613,7 +613,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_dates_times";
           version = "${version}";
-          sha256 = "0f2f250d479cadda4e0ef3a5e3d936ae7ba1a3f1199db6791e284e86203495b1";
+          hash = "sha256-Dy8lDUecrdpODvOl49k2rnuho/EZnbZ5HihOhiA0lbE=";
         };
 
         beamDeps = [
@@ -630,7 +630,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_languages";
           version = "${version}";
-          sha256 = "22fb1fef72b7b4b4872d243b34e7b83734247a78ad87377986bf719089cc447a";
+          hash = "sha256-Ivsf73K3tLSHLSQ7NOe4NzQkenithzd5hr9xkInMRHo=";
         };
 
         beamDeps = [
@@ -646,7 +646,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_numbers";
           version = "${version}";
-          sha256 = "6fd5a82f0785418fa8b698c0be2b1845dff92b77f1b3172c763d37868fb503d2";
+          hash = "sha256-b9WoLweFQY+otpjAvisYRd/5K3fxsxcsdj03ho+1A9I=";
         };
 
         beamDeps = [
@@ -665,7 +665,7 @@ let
         src = fetchHex {
           pkg = "ex_cldr_plugs";
           version = "${version}";
-          sha256 = "4f7b4a5fe061734cef7b62ff29118ed6ac72698cdd7bcfc97495db73611fe0fe";
+          hash = "sha256-T3tKX+Bhc0zve2L/KRGO1qxyaYzde8/JdJXbc2Ef4P4=";
         };
 
         beamDeps = [
@@ -683,7 +683,7 @@ let
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "3178c3a407c557d8343479e1ff117a96fd31bafe52a039079593fb0524ef61b0";
+          hash = "sha256-MXjDpAfFV9g0NHnh/xF6lv0xuv5SoDkHlZP7BSTvYbA=";
         };
 
         beamDeps = [
@@ -700,7 +700,7 @@ let
         src = fetchHex {
           pkg = "ex_ical";
           version = "${version}";
-          sha256 = "db76473b2ae0259e6633c6c479a5a4d8603f09497f55c88f9ef4d53d2b75befb";
+          hash = "sha256-23ZHOyrgJZ5mM8bEeaWk2GA/CUl/VciPnvTVPSt1vvs=";
         };
 
         beamDeps = [ timex ];
@@ -713,7 +713,7 @@ let
         src = fetchHex {
           pkg = "ex_machina";
           version = "${version}";
-          sha256 = "419aa7a39bde11894c87a615c4ecaa52d8f107bbdd81d810465186f783245bf8";
+          hash = "sha256-QZqno5veEYlMh6YVxOyqUtjxB7vdgdgQRlGG94MkW/g=";
         };
 
         beamDeps = [
@@ -729,7 +729,7 @@ let
         src = fetchHex {
           pkg = "ex_optimizer";
           version = "${version}";
-          sha256 = "e6f5c059bcd58b66be2f6f257fdc4f69b74b0fa5c9ddd669486af012e4b52286";
+          hash = "sha256-5vXAWbzVi2a+L28lf9xPabdLD6XJ3dZpSGrwEuS1IoY=";
         };
 
         beamDeps = [ file_info ];
@@ -742,7 +742,7 @@ let
         src = fetchHex {
           pkg = "ex_unit_notifier";
           version = "${version}";
-          sha256 = "55fffd6062e8d962fc44e8b06fa30a87dc7251ee2a69f520781a3bb29858c365";
+          hash = "sha256-Vf/9YGLo2WL8ROiwb6MKh9xyUe4qafUgeBo7sphYw2U=";
         };
 
         beamDeps = [ ];
@@ -755,7 +755,7 @@ let
         src = fetchHex {
           pkg = "excoveralls";
           version = "${version}";
-          sha256 = "1109bb911f3cb583401760be49c02cbbd16aed66ea9509fc5479335d284da60b";
+          hash = "sha256-EQm7kR88tYNAF2C+ScAsu9Fq7WbqlQn8VHkzXShNpgs=";
         };
 
         beamDeps = [
@@ -771,7 +771,7 @@ let
         src = fetchHex {
           pkg = "exgravatar";
           version = "${version}";
-          sha256 = "aca18ff9bd8991d3be3e5446d3bdefc051be084c1ffc9ab2d43b3e65339300e1";
+          hash = "sha256-rKGP+b2JkdO+PlRG073vwFG+CEwf/Jqy1Ds+ZTOTAOE=";
         };
 
         beamDeps = [ ];
@@ -784,7 +784,7 @@ let
         src = fetchHex {
           pkg = "expo";
           version = "${version}";
-          sha256 = "8c9bfa06ca017c9cb4020fabe980bc7fdb1aaec059fd004c2ab3bff03b1c599c";
+          hash = "sha256-jJv6BsoBfJy0Ag+r6YC8f9sarsBZ/QBMKrO/8DscWZw=";
         };
 
         beamDeps = [ ];
@@ -797,7 +797,7 @@ let
         src = fetchHex {
           pkg = "export";
           version = "${version}";
-          sha256 = "3da7444ff4053f1824352f4bdb13fbd2c28c93c2011786fb686b649fdca1021f";
+          hash = "sha256-PadET/QFPxgkNS9L2xP70sKMk8IBF4b7aGtkn9yhAh8=";
         };
 
         beamDeps = [ erlport ];
@@ -810,7 +810,7 @@ let
         src = fetchHex {
           pkg = "fast_html";
           version = "${version}";
-          sha256 = "f18e3c7668f82d3ae0b15f48d48feeb257e28aa5ab1b0dbf781c7312e5da029d";
+          hash = "sha256-8Y48dmj4LTrgsV9I1I/uslfiiqWrGw2/eBxzEuXaAp0=";
         };
 
         beamDeps = [
@@ -826,7 +826,7 @@ let
         src = fetchHex {
           pkg = "fast_sanitize";
           version = "${version}";
-          sha256 = "e8ad286d10d0386e15d67d0ee125245ebcfbc7d7290b08712ba9013c8c5e56e2";
+          hash = "sha256-6K0obRDQOG4V1n0O4SUkXrz7x9cpCwhxK6kBPIxeVuI=";
         };
 
         beamDeps = [
@@ -842,7 +842,7 @@ let
         src = fetchHex {
           pkg = "file_info";
           version = "${version}";
-          sha256 = "50e7ad01c2c8b9339010675fe4dc4a113b8d6ca7eddce24d1d74fd0e762781a5";
+          hash = "sha256-UOetAcLIuTOQEGdf5NxKETuNbKft3OJNHXT9DnYngaU=";
         };
 
         beamDeps = [ mimetype_parser ];
@@ -855,7 +855,7 @@ let
         src = fetchHex {
           pkg = "file_system";
           version = "${version}";
-          sha256 = "41195edbfb562a593726eda3b3e8b103a309b733ad25f3d642ba49696bf715dc";
+          hash = "sha256-QRle2/tWKlk3Ju2js+ixA6MJtzOtJfPWQrpJaWv3Fdw=";
         };
 
         beamDeps = [ ];
@@ -868,7 +868,7 @@ let
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "27fa185d3469bd8fc5947ef0f8d5c4e47f0af02eb6b070b63c868f69e3af0204";
+          hash = "sha256-J/oYXTRpvY/FlH7w+NXE5H8K8C62sHC2PIaPaeOvAgQ=";
         };
 
         beamDeps = [ ];
@@ -881,7 +881,7 @@ let
         src = fetchHex {
           pkg = "gen_smtp";
           version = "${version}";
-          sha256 = "5ee0375680bca8f20c4d85f58c2894441443a743355430ff33a783fe03296779";
+          hash = "sha256-XuA3VoC8qPIMTYX1jCiURBRDp0M1VDD/M6eD/gMpZ3k=";
         };
 
         beamDeps = [ ranch ];
@@ -894,7 +894,7 @@ let
         src = fetchHex {
           pkg = "geo";
           version = "${version}";
-          sha256 = "1dbdebf617183b54bc3c8ad7a36531a9a76ada8ca93f75f573b0ae94006168da";
+          hash = "sha256-Hb3r9hcYO1S8PIrXo2Uxqadq2oypP3X1c7CulABhaNo=";
         };
 
         beamDeps = [ jason ];
@@ -907,7 +907,7 @@ let
         src = fetchHex {
           pkg = "geo_postgis";
           version = "${version}";
-          sha256 = "0bebc5b00f8b11835066bd6213fbeeec03704b4a1c206920b81c1ec2201d185f";
+          hash = "sha256-C+vFsA+LEYNQZr1iE/vu7ANwS0ocIGkguBwewiAdGF8=";
         };
 
         beamDeps = [
@@ -925,7 +925,7 @@ let
         src = fetchHex {
           pkg = "geohax";
           version = "${version}";
-          sha256 = "893ef2f905213acb67c615d2c955d926b1be3676bfc2bd5ed7271b641dfa2224";
+          hash = "sha256-iT7y+QUhOstnxhXSyVXZJrG+Nna/wr1e1ycbZB36IiQ=";
         };
 
         beamDeps = [ ];
@@ -938,7 +938,7 @@ let
         src = fetchHex {
           pkg = "geolix";
           version = "${version}";
-          sha256 = "8742bf588ed0bb7def2c443204d09d355990846c6efdff96ded66aac24c301df";
+          hash = "sha256-h0K/WI7Qu33vLEQyBNCdNVmQhGxu/f+W3tZqrCTDAd8=";
         };
 
         beamDeps = [ ];
@@ -951,7 +951,7 @@ let
         src = fetchHex {
           pkg = "geolix_adapter_mmdb2";
           version = "${version}";
-          sha256 = "06ff962feae8a310cffdf86b74bfcda6e2d0dccb439bb1f62df2b657b1c0269b";
+          hash = "sha256-Bv+WL+rooxDP/fhrdL/NpuLQ3MtDm7H2LfK2V7HAJps=";
         };
 
         beamDeps = [
@@ -967,7 +967,7 @@ let
         src = fetchHex {
           pkg = "gettext";
           version = "${version}";
-          sha256 = "bdf75cdfcbe9e4622dd18e034b227d77dd17f0f133853a1c73b97b3d6c770e8b";
+          hash = "sha256-vfdc38vp5GIt0Y4DSyJ9d90X8PEzhTocc7l7PWx3Dos=";
         };
 
         beamDeps = [ expo ];
@@ -980,7 +980,7 @@ let
         src = fetchHex {
           pkg = "guardian";
           version = "${version}";
-          sha256 = "b189ff38cd46a22a8a824866a6867ca8722942347f13c33f7d23126af8821b52";
+          hash = "sha256-sYn/OM1GoiqKgkhmpoZ8qHIpQjR/E8M/fSMSaviCG1I=";
         };
 
         beamDeps = [
@@ -996,7 +996,7 @@ let
         src = fetchHex {
           pkg = "guardian_db";
           version = "${version}";
-          sha256 = "9c2ec4278efa34f9f1cc6ba795e552d41fdc7ffba5319d67eeb533b89392d183";
+          hash = "sha256-nC7EJ476NPnxzGunleVS1B/cf/ulMZ1n7rUzuJOS0YM=";
         };
 
         beamDeps = [
@@ -1014,7 +1014,7 @@ let
         src = fetchHex {
           pkg = "guardian_phoenix";
           version = "${version}";
-          sha256 = "21f439246715192b231f228680465d1ed5fbdf01555a4a3b17165532f5f9a08c";
+          hash = "sha256-IfQ5JGcVGSsjHyKGgEZdHtX73wFVWko7FxZVMvX5oIw=";
         };
 
         beamDeps = [
@@ -1030,7 +1030,7 @@ let
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "fe9094e5f1a2a2c0a7d10918fee36bfec0ec2a979994cff8cfe8058cd9af38e3";
+          hash = "sha256-/pCU5fGiosCn0QkY/uNr/sDsKpeZlM/4z+gFjNmvOOM=";
         };
 
         beamDeps = [
@@ -1051,7 +1051,7 @@ let
         src = fetchHex {
           pkg = "hammer";
           version = "${version}";
-          sha256 = "b9476d0c13883d2dc0cc72e786bac6ac28911fba7cc2e04b70ce6a6d9c4b2bdc";
+          hash = "sha256-uUdtDBOIPS3AzHLnhrrGrCiRH7p8wuBLcM5qbZxLK9w=";
         };
 
         beamDeps = [ poolboy ];
@@ -1064,7 +1064,7 @@ let
         src = fetchHex {
           pkg = "haversine";
           version = "${version}";
-          sha256 = "54dc48e895bc18a59437a37026c873634e17b648a64cb87bfafb96f64d607060";
+          hash = "sha256-VNxI6JW8GKWUN6NwJshzY04XtkimTLh7+vuW9k1gcGA=";
         };
 
         beamDeps = [ ];
@@ -1077,7 +1077,7 @@ let
         src = fetchHex {
           pkg = "hpax";
           version = "${version}";
-          sha256 = "2c87843d5a23f5f16748ebe77969880e29809580efdaccd615cd3bed628a8c13";
+          hash = "sha256-LIeEPVoj9fFnSOvneWmIDimAlYDv2szWFc077WKKjBM=";
         };
 
         beamDeps = [ ];
@@ -1090,7 +1090,7 @@ let
         src = fetchHex {
           pkg = "html_entities";
           version = "${version}";
-          sha256 = "c53ba390403485615623b9531e97696f076ed415e8d8058b1dbaa28181f4fdcc";
+          hash = "sha256-xTujkEA0hWFWI7lTHpdpbwdu1BXo2AWLHbqigYH0/cw=";
         };
 
         beamDeps = [ ];
@@ -1103,7 +1103,7 @@ let
         src = fetchHex {
           pkg = "http_signatures";
           version = "${version}";
-          sha256 = "f08aa9ac121829dae109d608d83c84b940ef2f183ae50f2dd1e9a8bc619d8be7";
+          hash = "sha256-8IqprBIYKdrhCdYI2DyEuUDvLxg65Q8t0emovGGdi+c=";
         };
 
         beamDeps = [ ];
@@ -1116,7 +1116,7 @@ let
         src = fetchHex {
           pkg = "httpoison";
           version = "${version}";
-          sha256 = "2bb350d26972e30c96e2ca74a1aaf8293d61d0742ff17f01e0279fef11599921";
+          hash = "sha256-K7NQ0mly4wyW4sp0oar4KT1h0HQv8X8B4Cef7xFZmSE=";
         };
 
         beamDeps = [ hackney ];
@@ -1129,7 +1129,7 @@ let
         src = fetchHex {
           pkg = "idna";
           version = "${version}";
-          sha256 = "92376eb7894412ed19ac475e4a86f7b413c1b9fbb5bd16dccd57934157944cea";
+          hash = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
         };
 
         beamDeps = [ unicode_util_compat ];
@@ -1142,7 +1142,7 @@ let
         src = fetchHex {
           pkg = "inet_cidr";
           version = "${version}";
-          sha256 = "d5b26da66603bb56c933c65214c72152f0de9a6ea53618b56d63302a68f6a90e";
+          hash = "sha256-1bJtpmYDu1bJM8ZSFMchUvDemm6lNhi1bWMwKmj2qQ4=";
         };
 
         beamDeps = [ ];
@@ -1155,7 +1155,7 @@ let
         src = fetchHex {
           pkg = "ip_reserved";
           version = "${version}";
-          sha256 = "55fcd2b6e211caef09ea3f54ef37d43030bec486325d12fe865ab5ed8140a4fe";
+          hash = "sha256-VfzStuIRyu8J6j9U7zfUMDC+xIYyXRL+hlq17YFApP4=";
         };
 
         beamDeps = [ inet_cidr ];
@@ -1168,7 +1168,7 @@ let
         src = fetchHex {
           pkg = "jason";
           version = "${version}";
-          sha256 = "fbb01ecdfd565b56261302f7e1fcc27c4fb8f32d56eab74db621fc154604a7a1";
+          hash = "sha256-+7Aezf1WW1YmEwL34fzCfE+48y1W6rdNtiH8FUYEp6E=";
         };
 
         beamDeps = [ decimal ];
@@ -1181,7 +1181,7 @@ let
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "6275cb75504f9c1e60eeacb771adfeee4905a9e182103aa59b53fed651ff9738";
+          hash = "sha256-YnXLdVBPnB5g7qy3ca3+7kkFqeGCEDqlm1P+1lH/lzg=";
         };
 
         beamDeps = [ ];
@@ -1194,7 +1194,7 @@ let
         src = fetchHex {
           pkg = "jumper";
           version = "${version}";
-          sha256 = "9b7782409021e01ab3c08270e26f36eb62976a38c1aa64b2eaf6348422f165e1";
+          hash = "sha256-m3eCQJAh4BqzwIJw4m8262KXajjBqmSy6vY0hCLxZeE=";
         };
 
         beamDeps = [ ];
@@ -1207,7 +1207,7 @@ let
         src = fetchHex {
           pkg = "junit_formatter";
           version = "${version}";
-          sha256 = "761fc5be4b4c15d8ba91a6dafde0b2c2ae6db9da7b8832a55b5a1deb524da72b";
+          hash = "sha256-dh/FvktMFdi6kaba/eCywq5tudp7iDKlW1od61JNpys=";
         };
 
         beamDeps = [ ];
@@ -1220,7 +1220,7 @@ let
         src = fetchHex {
           pkg = "linkify";
           version = "${version}";
-          sha256 = "3ef35a1377d47c25506e07c1c005ea9d38d700699d92ee92825f024434258177";
+          hash = "sha256-PvNaE3fUfCVQbgfBwAXqnTjXAGmdku6Sgl8CRDQlgXc=";
         };
 
         beamDeps = [ ];
@@ -1233,7 +1233,7 @@ let
         src = fetchHex {
           pkg = "makeup";
           version = "${version}";
-          sha256 = "5dc62fbdd0de44de194898b6710692490be74baa02d9d108bc29f007783b0b48";
+          hash = "sha256-XcYvvdDeRN4ZSJi2cQaSSQvnS6oC2dEIvCnwB3g7C0g=";
         };
 
         beamDeps = [ nimble_parsec ];
@@ -1246,7 +1246,7 @@ let
         src = fetchHex {
           pkg = "makeup_elixir";
           version = "${version}";
-          sha256 = "e127a341ad1b209bd80f7bd1620a15693a9908ed780c3b763bccf7d200c767c6";
+          hash = "sha256-4SejQa0bIJvYD3vRYgoVaTqZCO14DDt2O8z30gDHZ8Y=";
         };
 
         beamDeps = [
@@ -1262,7 +1262,7 @@ let
         src = fetchHex {
           pkg = "makeup_erlang";
           version = "${version}";
-          sha256 = "94d2e986428585a21516d7d7149781480013c56e30c6a233534bedf38867a59a";
+          hash = "sha256-lNLphkKFhaIVFtfXFJeBSAATxW4wxqIzU0vt84hnpZo=";
         };
 
         beamDeps = [ makeup ];
@@ -1275,7 +1275,7 @@ let
         src = fetchHex {
           pkg = "meck";
           version = "${version}";
-          sha256 = "81344f561357dc40a8344afa53767c32669153355b626ea9fcbc8da6b3045826";
+          hash = "sha256-gTRPVhNX3ECoNEr6U3Z8MmaRUzVbYm6p/LyNprMEWCY=";
         };
 
         beamDeps = [ ];
@@ -1288,7 +1288,7 @@ let
         src = fetchHex {
           pkg = "metrics";
           version = "${version}";
-          sha256 = "69b09adddc4f74a40716ae54d140f93beb0fb8978d8636eaded0c31b6f099f16";
+          hash = "sha256-abCa3dxPdKQHFq5U0UD5O+sPuJeNhjbq3tDDG28JnxY=";
         };
 
         beamDeps = [ ];
@@ -1301,7 +1301,7 @@ let
         src = fetchHex {
           pkg = "mime";
           version = "${version}";
-          sha256 = "da0d64a365c45bc9935cc5c8a7fc5e49a0e0f9932a761c55d6c52b142780a05c";
+          hash = "sha256-2g1ko2XEW8mTXMXIp/xeSaDg+ZMqdhxV1sUrFCeAoFw=";
         };
 
         beamDeps = [ ];
@@ -1314,7 +1314,7 @@ let
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "f278585650aa581986264638ebf698f8bb19df297f66ad91b18910dfc6e19323";
+          hash = "sha256-8nhYVlCqWBmGJkY46/aY+LsZ3yl/Zq2RsYkQ38bhkyM=";
         };
 
         beamDeps = [ ];
@@ -1327,7 +1327,7 @@ let
         src = fetchHex {
           pkg = "mimetype_parser";
           version = "${version}";
-          sha256 = "7d8f80c567807ce78cd93c938e7f4b0a20b1aaaaab914bf286f68457d9f7a852";
+          hash = "sha256-fY+AxWeAfOeM2TyTjn9LCiCxqqqrkUvyhvaEV9n3qFI=";
         };
 
         beamDeps = [ ];
@@ -1340,7 +1340,7 @@ let
         src = fetchHex {
           pkg = "mix_test_watch";
           version = "${version}";
-          sha256 = "8ce79fc69a304eec81ab6c1a05de2eb026a8959f65fb47f933ce8eb56018ba35";
+          hash = "sha256-jOefxpowTuyBq2waBd4usCaolZ9l+0f5M86OtWAYujU=";
         };
 
         beamDeps = [ file_system ];
@@ -1353,7 +1353,7 @@ let
         src = fetchHex {
           pkg = "mmdb2_decoder";
           version = "${version}";
-          sha256 = "316af0f388fac824782d944f54efe78e7c9691bbbdb0afd5cccdd0510adf559d";
+          hash = "sha256-MWrw84j6yCR4LZRPVO/njnyWkbu9sK/VzM3QUQrfVZ0=";
         };
 
         beamDeps = [ ];
@@ -1366,7 +1366,7 @@ let
         src = fetchHex {
           pkg = "mock";
           version = "${version}";
-          sha256 = "7fa82364c97617d79bb7d15571193fc0c4fe5afd0c932cef09426b3ee6fe2022";
+          hash = "sha256-f6gjZMl2F9ebt9FVcRk/wMT+Wv0MkyzvCUJrPub+ICI=";
         };
 
         beamDeps = [ meck ];
@@ -1379,7 +1379,7 @@ let
         src = fetchHex {
           pkg = "mogrify";
           version = "${version}";
-          sha256 = "0189b1e1de27455f2b9ae8cf88239cefd23d38de9276eb5add7159aea51731e6";
+          hash = "sha256-AYmx4d4nRV8rmujPiCOc79I9ON6Sduta3XFZrqUXMeY=";
         };
 
         beamDeps = [ ];
@@ -1392,7 +1392,7 @@ let
         src = fetchHex {
           pkg = "mox";
           version = "${version}";
-          sha256 = "d44474c50be02d5b72131070281a5d3895c0e7a95c780e90bc0cfe712f633a13";
+          hash = "sha256-1ER0xQvgLVtyExBwKBpdOJXA56lceA6QvAz+cS9jOhM=";
         };
 
         beamDeps = [ ];
@@ -1405,7 +1405,7 @@ let
         src = fetchHex {
           pkg = "nimble_csv";
           version = "${version}";
-          sha256 = "d0628117fcc2148178b034044c55359b26966c6eaa8e2ce15777be3bbc91b12a";
+          hash = "sha256-0GKBF/zCFIF4sDQETFU1myaWbG6qjizhV3e+O7yRsSo=";
         };
 
         beamDeps = [ ];
@@ -1418,7 +1418,7 @@ let
         src = fetchHex {
           pkg = "nimble_parsec";
           version = "${version}";
-          sha256 = "9c565862810fb383e9838c1dd2d7d2c437b3d13b267414ba6af33e50d2d1cf28";
+          hash = "sha256-nFZYYoEPs4Ppg4wd0tfSxDez0TsmdBS6avM+UNLRzyg=";
         };
 
         beamDeps = [ ];
@@ -1431,7 +1431,7 @@ let
         src = fetchHex {
           pkg = "nimble_pool";
           version = "${version}";
-          sha256 = "1c715055095d3f2705c4e236c18b618420a35490da94149ff8b580a2144f653f";
+          hash = "sha256-HHFQVQldPycFxOI2wYthhCCjVJDalBSf+LWAohRPZT8=";
         };
 
         beamDeps = [ ];
@@ -1444,7 +1444,7 @@ let
         src = fetchHex {
           pkg = "oauth2";
           version = "${version}";
-          sha256 = "8ac07f85b3307dd1acfeb0ec852f64161b22f57d0ce0c15e616a1dfc8ebe2b41";
+          hash = "sha256-isB/hbMwfdGs/rDshS9kFhsi9X0M4MFeYWod/I6+K0E=";
         };
 
         beamDeps = [ tesla ];
@@ -1457,7 +1457,7 @@ let
         src = fetchHex {
           pkg = "oauther";
           version = "${version}";
-          sha256 = "78eb888ea875c72ca27b0864a6f550bc6ee84f2eeca37b093d3d833fbcaec04e";
+          hash = "sha256-eOuIjqh1xyyiewhkpvVQvG7oTy7so3sJPT2DP7yuwE4=";
         };
 
         beamDeps = [ ];
@@ -1470,7 +1470,7 @@ let
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "fd3ccbbfdbb2bc77107c8790946f9821a831ed0720688485ee6adcd7863886cf";
+          hash = "sha256-/TzLv9uyvHcQfIeQlG+YIagx7QcgaISF7mrc14Y4hs8=";
         };
 
         beamDeps = [
@@ -1488,7 +1488,7 @@ let
         src = fetchHex {
           pkg = "paasaa";
           version = "${version}";
-          sha256 = "732ddfc21bac0831edb26aec468af3ec2b8997d74f6209810b1cc53199c29f2e";
+          hash = "sha256-cy3fwhusCDHtsmrsRorz7CuJl9dPYgmBCxzFMZnCny4=";
         };
 
         beamDeps = [ ];
@@ -1501,7 +1501,7 @@ let
         src = fetchHex {
           pkg = "parse_trans";
           version = "${version}";
-          sha256 = "620a406ce75dada827b82e453c19cf06776be266f5a67cff34e1ef2cbb60e49a";
+          hash = "sha256-YgpAbOddragnuC5FPBnPBndr4mb1pnz/NOHvLLtg5Jo=";
         };
 
         beamDeps = [ ];
@@ -1514,7 +1514,7 @@ let
         src = fetchHex {
           pkg = "phoenix";
           version = "${version}";
-          sha256 = "b1ec57f2e40316b306708fe59b92a16b9f6f4bf50ccfa41aa8c7feb79e0ec02a";
+          hash = "sha256-sexX8uQDFrMGcI/lm5Kha59vS/UMz6QaqMf+t54OwCo=";
         };
 
         beamDeps = [
@@ -1537,7 +1537,7 @@ let
         src = fetchHex {
           pkg = "phoenix_ecto";
           version = "${version}";
-          sha256 = "d36c401206f3011fefd63d04e8ef626ec8791975d9d107f9a0817d426f61ac07";
+          hash = "sha256-02xAEgbzAR/v1j0E6O9ibsh5GXXZ0Qf5oIF9Qm9hrAc=";
         };
 
         beamDeps = [
@@ -1554,7 +1554,7 @@ let
         src = fetchHex {
           pkg = "phoenix_html";
           version = "${version}";
-          sha256 = "923ebe6fec6e2e3b3e569dfbdc6560de932cd54b000ada0208b5f45024bdd76c";
+          hash = "sha256-kj6+b+xuLjs+Vp373GVg3pMs1UsACtoCCLX0UCS912w=";
         };
 
         beamDeps = [ plug ];
@@ -1567,7 +1567,7 @@ let
         src = fetchHex {
           pkg = "phoenix_live_reload";
           version = "${version}";
-          sha256 = "9bffb834e7ddf08467fe54ae58b5785507aaba6255568ae22b4d46e2bb3615ab";
+          hash = "sha256-m/+4NOfd8IRn/lSuWLV4VQequmJVVoriK01G4rs2Fas=";
         };
 
         beamDeps = [
@@ -1583,7 +1583,7 @@ let
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "daa17b3fbdfd6347aaade4db01a5dd24d23af0f4344e2e24934e8adfb4a11607";
+          hash = "sha256-2qF7P739Y0eqreTbAaXdJNI68PQ0Ti4kk06K37ShFgc=";
         };
 
         beamDeps = [
@@ -1604,7 +1604,7 @@ let
         src = fetchHex {
           pkg = "phoenix_pubsub";
           version = "${version}";
-          sha256 = "bba06bc1dcfd8cb086759f0edc94a8ba2bc8896d5331a1e2c2902bf8e36ee502";
+          hash = "sha256-u6Brwdz9jLCGdZ8O3JSouivIiW1TMaHiwpAr+ONu5QI=";
         };
 
         beamDeps = [ ];
@@ -1617,7 +1617,7 @@ let
         src = fetchHex {
           pkg = "phoenix_swoosh";
           version = "${version}";
-          sha256 = "4000eeba3f9d7d1a6bf56d2bd56733d5cadf41a7f0d8ffe5bb67e7d667e204a2";
+          hash = "sha256-QADuuj+dfRpr9W0r1Wcz1crfQafw2P/lu2fn1mfiBKI=";
         };
 
         beamDeps = [
@@ -1636,7 +1636,7 @@ let
         src = fetchHex {
           pkg = "phoenix_template";
           version = "${version}";
-          sha256 = "2c0c81f0e5c6753faf5cca2f229c9709919aba34fab866d3bc05060c9c444206";
+          hash = "sha256-LAyB8OXGdT+vXMovIpyXCZGaujT6uGbTvAUGDJxEQgY=";
         };
 
         beamDeps = [ phoenix_html ];
@@ -1649,7 +1649,7 @@ let
         src = fetchHex {
           pkg = "phoenix_view";
           version = "${version}";
-          sha256 = "cd34049af41be2c627df99cd4eaa71fc52a328c0c3d8e7d4aa28f880c30e7f64";
+          hash = "sha256-zTQEmvQb4sYn35nNTqpx/FKjKMDD2OfUqij4gMMOf2Q=";
         };
 
         beamDeps = [
@@ -1665,7 +1665,7 @@ let
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "cc4365a3c010a56af402e0809208873d113e9c38c401cabd88027ef4f5c01fd2";
+          hash = "sha256-zENlo8AQpWr0AuCAkgiHPRE+nDjEAcq9iAJ+9PXAH9I=";
         };
 
         beamDeps = [
@@ -1682,7 +1682,7 @@ let
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "53695bae57cc4e54566d993eb01074e4d894b65a3766f1c43e2c61a1b0f45ea9";
+          hash = "sha256-U2lbrlfMTlRWbZk+sBB05NiUtlo3ZvHEPixhobD0Xqk=";
         };
 
         beamDeps = [ ];
@@ -1695,7 +1695,7 @@ let
         src = fetchHex {
           pkg = "poolboy";
           version = "${version}";
-          sha256 = "dad79704ce5440f3d5a3681c8590b9dc25d1a561e8f5a9c995281012860901e3";
+          hash = "sha256-2teXBM5UQPPVo2gchZC53CXRpWHo9anJlSgQEoYJAeM=";
         };
 
         beamDeps = [ ];
@@ -1708,7 +1708,7 @@ let
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "6458f7d5b70652bc81c3ea759f91736c16a31be000f306d3c64bcdfe9a18b3cc";
+          hash = "sha256-ZFj31bcGUryBw+p1n5FzbBajG+AA8wbTxkvN/poYs8w=";
         };
 
         beamDeps = [
@@ -1725,7 +1725,7 @@ let
         src = fetchHex {
           pkg = "progress_bar";
           version = "${version}";
-          sha256 = "6981c2b25ab24aecc91a2dc46623658e1399c21a2ae24db986b90d678530f2b7";
+          hash = "sha256-aYHCslqySuzJGi3EZiNljhOZwhoq4k25hrkNZ4Uw8rc=";
         };
 
         beamDeps = [ decimal ];
@@ -1738,7 +1738,7 @@ let
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "244ee3fa2a6175270d8e1fc59024fd9dbc76294a321057de8f803b1479e76916";
+          hash = "sha256-JE7j+iphdScNjh/FkCT9nbx2KUoyEFfej4A7FHnnaRY=";
         };
 
         beamDeps = [ ];
@@ -1751,7 +1751,7 @@ let
         src = fetchHex {
           pkg = "remote_ip";
           version = "${version}";
-          sha256 = "616ffdf66aaad6a72fc546dabf42eed87e2a99e97b09cbd92b10cc180d02ed74";
+          hash = "sha256-YW/99mqq1qcvxUbav0Lu2H4qmel7CcvZKxDMGA0C7XQ=";
         };
 
         beamDeps = [
@@ -1767,7 +1767,7 @@ let
         src = fetchHex {
           pkg = "replug";
           version = "${version}";
-          sha256 = "f71f7a57e944e854fe4946060c6964098e53958074c69fb844b96e0bd58cfa60";
+          hash = "sha256-9x96V+lE6FT+SUYGDGlkCY5TlYB0xp+4RLluC9WM+mA=";
         };
 
         beamDeps = [ plug ];
@@ -1780,7 +1780,7 @@ let
         src = fetchHex {
           pkg = "sentry";
           version = "${version}";
-          sha256 = "f9fc7641ef61e885510f5e5963c2948b9de1de597c63f781e9d3d6c9c8681ab4";
+          hash = "sha256-+fx2Qe9h6IVRD15ZY8KUi53h3ll8Y/eB6dPWychoGrQ=";
         };
 
         beamDeps = [
@@ -1797,7 +1797,7 @@ let
         src = fetchHex {
           pkg = "shortuuid";
           version = "${version}";
-          sha256 = "dfd8f80f514cbb91622cb83f4ac0d6e2f06d98cc6d4aeba94444a212289d0d39";
+          hash = "sha256-39j4D1FMu5FiLLg/SsDW4vBtmMxtSuupRESiEiidDTk=";
         };
 
         beamDeps = [ ];
@@ -1810,7 +1810,7 @@ let
         src = fetchHex {
           pkg = "sitemapper";
           version = "${version}";
-          sha256 = "7cd42b454035da457151c9b6a314b688b5bbe5383add95badc65d013c25989c5";
+          hash = "sha256-fNQrRUA12kVxUcm2oxS2iLW75Tg63ZW63GXQE8JZicU=";
         };
 
         beamDeps = [ xml_builder ];
@@ -1823,7 +1823,7 @@ let
         src = fetchHex {
           pkg = "sleeplocks";
           version = "${version}";
-          sha256 = "9fe5d048c5b781d6305c1a3a0f40bb3dfc06f49bf40571f3d2d0c57eaa7f59a5";
+          hash = "sha256-n+XQSMW3gdYwXBo6D0C7PfwG9Jv0BXHz0tDFfqp/WaU=";
         };
 
         beamDeps = [ ];
@@ -1836,7 +1836,7 @@ let
         src = fetchHex {
           pkg = "slugger";
           version = "${version}";
-          sha256 = "20d0ded0e712605d1eae6c5b4889581c3460d92623a930ddda91e0e609b5afba";
+          hash = "sha256-INDe0OcSYF0ermxbSIlYHDRg2SYjqTDd2pHg5gm1r7o=";
         };
 
         beamDeps = [ ];
@@ -1849,7 +1849,7 @@ let
         src = fetchHex {
           pkg = "slugify";
           version = "${version}";
-          sha256 = "cb090bbeb056b312da3125e681d98933a360a70d327820e4b7f91645c4d8be76";
+          hash = "sha256-ywkLvrBWsxLaMSXmgdmJM6Ngpw0yeCDkt/kWRcTYvnY=";
         };
 
         beamDeps = [ ];
@@ -1862,7 +1862,7 @@ let
         src = fetchHex {
           pkg = "sobelow";
           version = "${version}";
-          sha256 = "cd6e9026b85fc35d7529da14f95e85a078d9dd1907a9097b3ba6ac7ebbe34a0d";
+          hash = "sha256-zW6QJrhfw111KdoU+V6FoHjZ3RkHqQl7O6asfrvjSg0=";
         };
 
         beamDeps = [ jason ];
@@ -1875,7 +1875,7 @@ let
         src = fetchHex {
           pkg = "ssl_verify_fun";
           version = "${version}";
-          sha256 = "fe4c190e8f37401d30167c8c405eda19469f34577987c76dde613e838bbc67f8";
+          hash = "sha256-/kwZDo83QB0wFnyMQF7aGUafNFd5h8dt3mE+g4u8Z/g=";
         };
 
         beamDeps = [ ];
@@ -1888,7 +1888,7 @@ let
         src = fetchHex {
           pkg = "struct_access";
           version = "${version}";
-          sha256 = "e4c411dcc0226081b95709909551fc92b8feb1a3476108348ea7e3f6c12e586a";
+          hash = "sha256-5MQR3MAiYIG5VwmQlVH8krj+saNHYQg0jqfj9sEuWGo=";
         };
 
         beamDeps = [ ];
@@ -1901,7 +1901,7 @@ let
         src = fetchHex {
           pkg = "sweet_xml";
           version = "${version}";
-          sha256 = "e7c4b0bdbf460c928234951def54fe87edf1a170f6896675443279e2dbeba167";
+          hash = "sha256-58Swvb9GDJKCNJUd71T+h+3xoXD2iWZ1RDJ54tvroWc=";
         };
 
         beamDeps = [ ];
@@ -1914,7 +1914,7 @@ let
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "97a667b96ca8cc48a4679f6cd1f40a36d8701cf052587298473614caa70f164a";
+          hash = "sha256-l6ZnuWyozEikZ59s0fQKNthwHPBSWHKYRzYUyqcPFko=";
         };
 
         beamDeps = [
@@ -1935,7 +1935,7 @@ let
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "dad9ce9d8effc621708f99eac538ef1cbe05d6a874dd741de2e689c47feafed5";
+          hash = "sha256-2tnOnY7/xiFwj5nqxTjvHL4F1qh03XQd4uaJxH/q/tU=";
         };
 
         beamDeps = [ ];
@@ -1948,7 +1948,7 @@ let
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "10501f360cd926a309501287470372af1a6e1cbed0f43949203a4c13300bc79f";
+          hash = "sha256-EFAfNgzZJqMJUBKHRwNyrxpuHL7Q9DlJIDpMEzALx58=";
         };
 
         beamDeps = [
@@ -1967,7 +1967,7 @@ let
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "2be6954916fdfe4756af3239fb6b6d75d0b8063b5df03ba76fd8a4c87849e180";
+          hash = "sha256-K+aVSRb9/kdWrzI5+2ttddC4Bjtd8Dunb9ikyHhJ4YA=";
         };
 
         beamDeps = [ telemetry ];
@@ -1980,7 +1980,7 @@ let
         src = fetchHex {
           pkg = "timex";
           version = "${version}";
-          sha256 = "8b9024f7efbabaf9bd7aa04f65cf8dcd7c9818ca5737677c7b76acbc6a94d1aa";
+          hash = "sha256-i5Ak9++6uvm9eqBPZc+NzXyYGMpXN2d8e3asvGqU0ao=";
         };
 
         beamDeps = [
@@ -1997,7 +1997,7 @@ let
         src = fetchHex {
           pkg = "tls_certificate_check";
           version = "${version}";
-          sha256 = "6cee6cffc35a390840d48d463541d50746a7b0e421acaadb833cfc7961e490e7";
+          hash = "sha256-bO5s/8NaOQhA1I1GNUHVB0ansOQhrKrbgzz8eWHkkOc=";
         };
 
         beamDeps = [ ssl_verify_fun ];
@@ -2010,7 +2010,7 @@ let
         src = fetchHex {
           pkg = "tz_world";
           version = "${version}";
-          sha256 = "d1a345e07b3378c4c902ad54fbd5d54c8c3dd55dba883b7407fe57bcec45ff2a";
+          hash = "sha256-0aNF4HszeMTJAq1U+9XVTIw91V26iDt0B/5XvOxF/yo=";
         };
 
         beamDeps = [
@@ -2028,7 +2028,7 @@ let
         src = fetchHex {
           pkg = "tzdata";
           version = "${version}";
-          sha256 = "a69cec8352eafcd2e198dea28a34113b60fdc6cb57eb5ad65c10292a6ba89787";
+          hash = "sha256-ppzsg1Lq/NLhmN6iijQRO2D9xstX61rWXBApKmuol4c=";
         };
 
         beamDeps = [ hackney ];
@@ -2041,7 +2041,7 @@ let
         src = fetchHex {
           pkg = "ueberauth";
           version = "${version}";
-          sha256 = "f2d3172e52821375bccb8460e5fa5cb91cfd60b19b636b6e57e9759b6f8c10c1";
+          hash = "sha256-8tMXLlKCE3W8y4Rg5fpcuRz9YLGbY2tuV+l1m2+MEME=";
         };
 
         beamDeps = [ plug ];
@@ -2054,7 +2054,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_cas";
           version = "${version}";
-          sha256 = "5068ae2b9e217c2f05aa9a67483a6531e21ba0be9a6f6c8749bb7fd1599be321";
+          hash = "sha256-UGiuK54hfC8FqppnSDplMeIboL6ab2yHSbt/0Vmb4yE=";
         };
 
         beamDeps = [
@@ -2071,7 +2071,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_discord";
           version = "${version}";
-          sha256 = "d6f98ef91abb4ddceada4b7acba470e0e68c4d2de9735ff2f24172a8e19896b4";
+          hash = "sha256-1vmO+Rq7Tdzq2kt6y6Rw4OaMTS3pc1/y8kFyqOGYlrQ=";
         };
 
         beamDeps = [
@@ -2087,7 +2087,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_facebook";
           version = "${version}";
-          sha256 = "bf8ce5d66b1c50da8abff77e8086c1b710bdde63f4acaef19a651ba43a9537a8";
+          hash = "sha256-v4zl1mscUNqKv/d+gIbBtxC93mP0rK7xmmUbpDqVN6g=";
         };
 
         beamDeps = [
@@ -2103,7 +2103,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_github";
           version = "${version}";
-          sha256 = "ae0ab2879c32cfa51d7287a48219b262bfdab0b7ec6629f24160564247493cc6";
+          hash = "sha256-rgqyh5wyz6UdcoekghmyYr/asLfsZinyQWBWQkdJPMY=";
         };
 
         beamDeps = [
@@ -2119,7 +2119,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_gitlab_strategy";
           version = "${version}";
-          sha256 = "e86e2e794bb063c07c05a6b1301b73f2be3ba9308d8f47ecc4d510ef9226091e";
+          hash = "sha256-6G4ueUuwY8B8BaaxMBtz8r47qTCNj0fsxNUQ75ImCR4=";
         };
 
         beamDeps = [
@@ -2135,7 +2135,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_google";
           version = "${version}";
-          sha256 = "7f7deacd679b2b66e3bffb68ecc77aa1b5396a0cbac2941815f253128e458c38";
+          hash = "sha256-f33qzWebK2bjv/to7Md6obU5agy6wpQYFfJTEo5FjDg=";
         };
 
         beamDeps = [
@@ -2151,7 +2151,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_keycloak_strategy";
           version = "${version}";
-          sha256 = "c03027937bddcbd9ff499e457f9bb05f79018fa321abf79ebcfed2af0007211b";
+          hash = "sha256-wDAnk3vdy9n/SZ5Ff5uwX3kBj6Mhq/eevP7SrwAHIRs=";
         };
 
         beamDeps = [
@@ -2167,7 +2167,7 @@ let
         src = fetchHex {
           pkg = "ueberauth_twitter";
           version = "${version}";
-          sha256 = "83ca8ea3e1a3f976f1adbebfb323b9ebf53af453fbbf57d0486801a303b16065";
+          hash = "sha256-g8qOo+Gj+Xbxrb6/syO56/U69FP7v1fQSGgBowOxYGU=";
         };
 
         beamDeps = [
@@ -2184,7 +2184,7 @@ let
         src = fetchHex {
           pkg = "unicode_util_compat";
           version = "${version}";
-          sha256 = "25eee6d67df61960cf6a794239566599b09e17e668d3700247bc498638152521";
+          hash = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
         };
 
         beamDeps = [ ];
@@ -2197,7 +2197,7 @@ let
         src = fetchHex {
           pkg = "unplug";
           version = "${version}";
-          sha256 = "d171a85758aa412d4e85b809c203e1b1c4c76a4d6ab58e68dc9a8a8acd9b7c3a";
+          hash = "sha256-0XGoV1iqQS1OhbgJwgPhscTHak1qtY5o3JqKis2bfDo=";
         };
 
         beamDeps = [ plug ];
@@ -2210,7 +2210,7 @@ let
         src = fetchHex {
           pkg = "unsafe";
           version = "${version}";
-          sha256 = "b485231683c3ab01a9cd44cb4a79f152c6f3bb87358439c6f68791b85c2df675";
+          hash = "sha256-tIUjFoPDqwGpzUTLSnnxUsbzu4c1hDnG9oeRuFwt9nU=";
         };
 
         beamDeps = [ ];
@@ -2223,7 +2223,7 @@ let
         src = fetchHex {
           pkg = "vite_phx";
           version = "${version}";
-          sha256 = "08b1726094a131490ff0a2c7764c4cdd4b5cdf8ba9762638a5dd4bcd9e5fc936";
+          hash = "sha256-CLFyYJShMUkP8KLHdkxM3Utc34updiY4pd1LzZ5fyTY=";
         };
 
         beamDeps = [
@@ -2239,7 +2239,7 @@ let
         src = fetchHex {
           pkg = "websock";
           version = "${version}";
-          sha256 = "6105453d7fac22c712ad66fab1d45abdf049868f253cf719b625151460b8b453";
+          hash = "sha256-YQVFPX+sIscSrWb6sdRavfBJho8lPPcZtiUVFGC4tFM=";
         };
 
         beamDeps = [ ];
@@ -2252,7 +2252,7 @@ let
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "4b977ba4a01918acbf77045ff88de7f6972c2a009213c515a445c48f224ffce9";
+          hash = "sha256-S5d7pKAZGKy/dwRf+I3n9pcsKgCSE8UVpEXEjyJP/Ok=";
         };
 
         beamDeps = [
@@ -2269,7 +2269,7 @@ let
         src = fetchHex {
           pkg = "xml_builder";
           version = "${version}";
-          sha256 = "9d66d52fb917565d358166a4314078d39ef04d552904de96f8e73f68f64a62c9";
+          hash = "sha256-nWbVL7kXVl01gWakMUB4057wTVUpBN6W+Oc/aPZKYsk=";
         };
 
         beamDeps = [ ];
diff --git a/pkgs/servers/pleroma/default.nix b/pkgs/servers/pleroma/default.nix
index cb9dc6e2ce8c..1fbba82d8462 100644
--- a/pkgs/servers/pleroma/default.nix
+++ b/pkgs/servers/pleroma/default.nix
@@ -26,7 +26,7 @@ beamPackages.mixRelease rec {
     owner = "pleroma";
     repo = "pleroma";
     rev = "v${version}";
-    sha256 = "sha256-mZcr+LlRQFDZVU5yAm0XkFdFHCDp4DZNLoVUlWxknMI=";
+    hash = "sha256-mZcr+LlRQFDZVU5yAm0XkFdFHCDp4DZNLoVUlWxknMI=";
   };
 
   patches = [ ./Revert-Config-Restrict-permissions-of-OTP-config.patch ];
@@ -148,7 +148,7 @@ beamPackages.mixRelease rec {
         src = beamPackages.fetchHex {
           pkg = name;
           inherit version;
-          sha256 = "0fnx2pm1n2m0zs2skivv43s42hrgpq9i143p9mngw9f3swjqpxvx";
+          hash = "sha256-ffeLJdfDJf5sTXeQEBO+L0NB9CB7x6mF/qAKG+oV3To=";
         };
 
         patchPhase = ''
@@ -166,7 +166,7 @@ beamPackages.mixRelease rec {
         src = fetchHex {
           pkg = "${name}";
           inherit version;
-          sha256 = "120znzz0yw1994nk6v28zql9plgapqpv51n9g6qm6md1f4x7gj0z";
+          hash = "sha256-H8h3OnGhVVOxecmGsi++6tGbKP5IbDMtSSlwD/63H4g=";
         };
 
         beamDeps = [ ];
diff --git a/pkgs/servers/pleroma/mix.nix b/pkgs/servers/pleroma/mix.nix
index 4347e45fa236..be9d2e02b324 100644
--- a/pkgs/servers/pleroma/mix.nix
+++ b/pkgs/servers/pleroma/mix.nix
@@ -22,7 +22,7 @@ let
         src = fetchHex {
           pkg = "accept";
           version = "${version}";
-          sha256 = "11b18c220bcc2eab63b5470c038ef10eb6783bcb1fcdb11aa4137defa5ac1bb8";
+          hash = "sha256-EbGMIgvMLqtjtUcMA47xDrZ4O8sfzbEapBN976WsG7g=";
         };
 
         beamDeps = [ ];
@@ -35,7 +35,7 @@ let
         src = fetchHex {
           pkg = "argon2_elixir";
           version = "${version}";
-          sha256 = "f9da27cf060c9ea61b1bd47837a28d7e48a8f6fa13a745e252556c14f9132c7f";
+          hash = "sha256-+donzwYMnqYbG9R4N6KNfkio9voTp0XiUlVsFPkTLH8=";
         };
 
         beamDeps = [
@@ -51,7 +51,7 @@ let
         src = fetchHex {
           pkg = "bandit";
           version = "${version}";
-          sha256 = "f21579a29ea4bc08440343b2b5f16f7cddf2fea5725d31b72cf973ec729079e1";
+          hash = "sha256-8hV5op6kvAhEA0OytfFvfN3y/qVyXTG3LPlz7HKQeeE=";
         };
 
         beamDeps = [
@@ -70,7 +70,7 @@ let
         src = fetchHex {
           pkg = "base62";
           version = "${version}";
-          sha256 = "d41336bda8eaa5be197f1e4592400513ee60518e5b9f4dcf38f4b4dae6f377bb";
+          hash = "sha256-1BM2vajqpb4Zfx5FkkAFE+5gUY5bn03POPS02ubzd7s=";
         };
 
         beamDeps = [ custom_base ];
@@ -83,7 +83,7 @@ let
         src = fetchHex {
           pkg = "bbcode_pleroma";
           version = "${version}";
-          sha256 = "19851074419a5fedb4ef49e1f01b30df504bb5dbb6d6adfc135238063bebd1c3";
+          hash = "sha256-GYUQdEGaX+2070nh8Bsw31BLtdu21q38E1I4Bjvr0cM=";
         };
 
         beamDeps = [ nimble_parsec ];
@@ -96,7 +96,7 @@ let
         src = fetchHex {
           pkg = "bcrypt_elixir";
           version = "${version}";
-          sha256 = "42182d5f46764def15bf9af83739e3bf4ad22661b1c34fc3e88558efced07279";
+          hash = "sha256-QhgtX0Z2Te8Vv5r4Nznjv0rSJmGxw0/D6IVY787Qcnk=";
         };
 
         beamDeps = [
@@ -112,7 +112,7 @@ let
         src = fetchHex {
           pkg = "benchee";
           version = "${version}";
-          sha256 = "34f4294068c11b2bd2ebf2c59aac9c7da26ffa0068afdf3419f1b176e16c5f81";
+          hash = "sha256-NPQpQGjBGyvS6/LFmqycfaJv+gBor980GfGxduFsX4E=";
         };
 
         beamDeps = [
@@ -128,7 +128,7 @@ let
         src = fetchHex {
           pkg = "rinpatch_blurhash";
           version = "${version}";
-          sha256 = "19911a5dcbb0acb9710169a72f702bce6cb048822b12de566ccd82b2cc42b907";
+          hash = "sha256-GZEaXcuwrLlxAWmnL3ArzmywSIIrEt5WbM2CssxCuQc=";
         };
 
         beamDeps = [ mogrify ];
@@ -141,7 +141,7 @@ let
         src = fetchHex {
           pkg = "bunt";
           version = "${version}";
-          sha256 = "dc5f86aa08a5f6fa6b8096f0735c4e76d54ae5c9fa2c143e5a1fc7c1cd9bb6b5";
+          hash = "sha256-3F+Gqgil9vprgJbwc1xOdtVK5cn6LBQ+Wh/Hwc2btrU=";
         };
 
         beamDeps = [ ];
@@ -154,7 +154,7 @@ let
         src = fetchHex {
           pkg = "cachex";
           version = "${version}";
-          sha256 = "ebf24e373883bc8e0c8d894a63bbe102ae13d918f790121f5cfe6e485cc8e2e2";
+          hash = "sha256-6/JONziDvI4MjYlKY7vhAq4T2Rj3kBIfXP5uSFzI4uI=";
         };
 
         beamDeps = [
@@ -172,7 +172,7 @@ let
         src = fetchHex {
           pkg = "calendar";
           version = "${version}";
-          sha256 = "990e9581920c82912a5ee50e62ff5ef96da6b15949a2ee4734f935fdef0f0a6f";
+          hash = "sha256-mQ6VgZIMgpEqXuUOYv9e+W2msVlJou5HNPk1/e8PCm8=";
         };
 
         beamDeps = [ tzdata ];
@@ -185,7 +185,7 @@ let
         src = fetchHex {
           pkg = "castore";
           version = "${version}";
-          sha256 = "0b2b66d2ee742cb1d9cb8c8be3b43c3a70ee8651f37b75a8b982e036752983f1";
+          hash = "sha256-Cytm0u50LLHZy4yL47Q8OnDuhlHze3WouYLgNnUpg/E=";
         };
 
         beamDeps = [ ];
@@ -198,7 +198,7 @@ let
         src = fetchHex {
           pkg = "cc_precompiler";
           version = "${version}";
-          sha256 = "9dcab3d0f3038621f1601f13539e7a9ee99843862e66ad62827b0c42b2f58a54";
+          hash = "sha256-ncqz0PMDhiHxYB8TU556numYQ4YuZq1ignsMQrL1ilQ=";
         };
 
         beamDeps = [ elixir_make ];
@@ -211,7 +211,7 @@ let
         src = fetchHex {
           pkg = "certifi";
           version = "${version}";
-          sha256 = "ee68d85df22e554040cdb4be100f33873ac6051387baf6a8f6ce82272340ff1c";
+          hash = "sha256-7mjYXfIuVUBAzbS+EA8zhzrGBROHuvao9s6CJyNA/xw=";
         };
 
         beamDeps = [ ];
@@ -224,7 +224,7 @@ let
         src = fetchHex {
           pkg = "combine";
           version = "${version}";
-          sha256 = "1b1dbc1790073076580d0d1d64e42eae2366583e7aecd455d1215b0d16f2451b";
+          hash = "sha256-Gx28F5AHMHZYDQ0dZOQuriNmWD567NRV0SFbDRbyRRs=";
         };
 
         beamDeps = [ ];
@@ -237,7 +237,7 @@ let
         src = fetchHex {
           pkg = "comeonin";
           version = "${version}";
-          sha256 = "796393a9e50d01999d56b7b8420ab0481a7538d0caf80919da493b4a6e51faf1";
+          hash = "sha256-eWOTqeUNAZmdVre4QgqwSBp1ONDK+AkZ2kk7Sm5R+vE=";
         };
 
         beamDeps = [ ];
@@ -250,7 +250,7 @@ let
         src = fetchHex {
           pkg = "concurrent_limiter";
           version = "${version}";
-          sha256 = "53968ff238c0fbb4d7ed76ddb1af0be6f3b2f77909f6796e249e737c505a16eb";
+          hash = "sha256-U5aP8jjA+7TX7Xbdsa8L5vOy93kJ9nluJJ5zfFBaFus=";
         };
 
         beamDeps = [ telemetry ];
@@ -263,7 +263,7 @@ let
         src = fetchHex {
           pkg = "connection";
           version = "${version}";
-          sha256 = "722c1eb0a418fbe91ba7bd59a47e28008a189d47e37e0e7bb85585a016b2869c";
+          hash = "sha256-ciwesKQY++kbp71ZpH4oAIoYnUfjfg57uFWFoBayhpw=";
         };
 
         beamDeps = [ ];
@@ -276,7 +276,7 @@ let
         src = fetchHex {
           pkg = "cors_plug";
           version = "${version}";
-          sha256 = "ee4ae1418e6ce117fc42c2ba3e6cbdca4e95ecd2fe59a05ec6884ca16d469aea";
+          hash = "sha256-7krhQY5s4Rf8QsK6Pmy9yk6V7NL+WaBexohMoW1Gmuo=";
         };
 
         beamDeps = [ plug ];
@@ -289,7 +289,7 @@ let
         src = fetchHex {
           pkg = "covertool";
           version = "${version}";
-          sha256 = "5db3fcd82180d8ea4ad857d4d1ab21a8d31b5aee0d60d2f6c0f9e25a411d1e21";
+          hash = "sha256-XbP82CGA2OpK2FfU0ashqNMbWu4NYNL2wPniWkEdHiE=";
         };
 
         beamDeps = [ ];
@@ -302,7 +302,7 @@ let
         src = fetchHex {
           pkg = "cowboy";
           version = "${version}";
-          sha256 = "8a7abe6d183372ceb21caa2709bec928ab2b72e18a3911aa1771639bef82651e";
+          hash = "sha256-inq+bRgzcs6yHKonCb7JKKsrcuGKORGqF3Fjm++CZR4=";
         };
 
         beamDeps = [
@@ -318,7 +318,7 @@ let
         src = fetchHex {
           pkg = "cowboy_telemetry";
           version = "${version}";
-          sha256 = "7d98bac1ee4565d31b62d59f8823dfd8356a169e7fcbb83831b8a5397404c9de";
+          hash = "sha256-fZi6we5FZdMbYtWfiCPf2DVqFp5/y7g4MbilOXQEyd4=";
         };
 
         beamDeps = [
@@ -334,7 +334,7 @@ let
         src = fetchHex {
           pkg = "cowlib";
           version = "${version}";
-          sha256 = "e1e1284dc3fc030a64b1ad0d8382ae7e99da46c3246b815318a4b848873800a4";
+          hash = "sha256-4eEoTcP8Awpksa0Ng4KufpnaRsMka4FTGKS4SIc4AKQ=";
         };
 
         beamDeps = [ ];
@@ -347,7 +347,7 @@ let
         src = fetchHex {
           pkg = "credo";
           version = "${version}";
-          sha256 = "8bc87496c9aaacdc3f90f01b7b0582467b69b4bd2441fe8aae3109d843cc2f2e";
+          hash = "sha256-i8h0lsmqrNw/kPAbewWCRntptL0kQf6KrjEJ2EPMLy4=";
         };
 
         beamDeps = [
@@ -364,7 +364,7 @@ let
         src = fetchHex {
           pkg = "crontab";
           version = "${version}";
-          sha256 = "1gkb7ps38j789acj8dw2q7jnhhw43idyvh36fb3i52yjkhli7ra8";
+          hash = "sha256-SOUTKZzSixLHcmbA7VschENo5cGCNySZSuhINPQ9a74=";
         };
 
         beamDeps = [ ecto ];
@@ -377,7 +377,7 @@ let
         src = fetchHex {
           pkg = "custom_base";
           version = "${version}";
-          sha256 = "8df019facc5ec9603e94f7270f1ac73ddf339f56ade76a721eaa57c1493ba463";
+          hash = "sha256-jfAZ+sxeyWA+lPcnDxrHPd8zn1at52pyHqpXwUk7pGM=";
         };
 
         beamDeps = [ ];
@@ -390,7 +390,7 @@ let
         src = fetchHex {
           pkg = "db_connection";
           version = "${version}";
-          sha256 = "dcf08f31b2701f857dfc787fbad78223d61a32204f217f15e881dd93e4bdd3ff";
+          hash = "sha256-3PCPMbJwH4V9/Hh/uteCI9YaMiBPIX8V6IHdk+S90/8=";
         };
 
         beamDeps = [ telemetry ];
@@ -403,7 +403,7 @@ let
         src = fetchHex {
           pkg = "decimal";
           version = "${version}";
-          sha256 = "53cfe5f497ed0e7771ae1a475575603d77425099ba5faef9394932b35020ffcc";
+          hash = "sha256-U8/l9JftDndxrhpHVXVgPXdCUJm6X675OUkys1Ag/8w=";
         };
 
         beamDeps = [ ];
@@ -416,7 +416,7 @@ let
         src = fetchHex {
           pkg = "deep_merge";
           version = "${version}";
-          sha256 = "ce708e5f094b9cd4e8f2be4f00d2f4250c4095be93f8cd6d018c753894885430";
+          hash = "sha256-znCOXwlLnNTo8r5PANL0JQxAlb6T+M1tAYx1OJSIVDA=";
         };
 
         beamDeps = [ ];
@@ -429,7 +429,7 @@ let
         src = fetchHex {
           pkg = "dialyxir";
           version = "${version}";
-          sha256 = "bf2cfb75cd5c5006bec30141b131663299c661a864ec7fbbc72dfa557487a986";
+          hash = "sha256-vyz7dc1cUAa+wwFBsTFmMpnGYahk7H+7xy36VXSHqYY=";
         };
 
         beamDeps = [ erlex ];
@@ -442,7 +442,7 @@ let
         src = fetchHex {
           pkg = "earmark";
           version = "${version}";
-          sha256 = "798d86db3d79964e759ddc0c077d5eb254968ed426399fbf5a62de2b5ff8910a";
+          hash = "sha256-eY2G2z15lk51ndwMB31eslSWjtQmOZ+/WmLeK1/4kQo=";
         };
 
         beamDeps = [ ];
@@ -455,7 +455,7 @@ let
         src = fetchHex {
           pkg = "earmark_parser";
           version = "${version}";
-          sha256 = "06553a88d1f1846da9ef066b87b57c6f605552cfbe40d20bd8d59cc6bde41944";
+          hash = "sha256-BlU6iNHxhG2p7wZrh7V8b2BVUs++QNIL2NWcxr3kGUQ=";
         };
 
         beamDeps = [ ];
@@ -468,7 +468,7 @@ let
         src = fetchHex {
           pkg = "ecto";
           version = "${version}";
-          sha256 = "3c38bca2c6f8d8023f2145326cc8a80100c3ffe4dcbd9842ff867f7fc6156c65";
+          hash = "sha256-PDi8osb42AI/IUUybMioAQDD/+TcvZhC/4Z/f8YVbGU=";
         };
 
         beamDeps = [
@@ -485,7 +485,7 @@ let
         src = fetchHex {
           pkg = "ecto_enum";
           version = "${version}";
-          sha256 = "8fb55c087181c2b15eee406519dc22578fa60dd82c088be376d0010172764ee4";
+          hash = "sha256-j7VcCHGBwrFe7kBlGdwiV4+mDdgsCIvjdtABAXJ2TuQ=";
         };
 
         beamDeps = [
@@ -502,7 +502,7 @@ let
         src = fetchHex {
           pkg = "ecto_psql_extras";
           version = "${version}";
-          sha256 = "b6127f3a5c6fc3d84895e4768cc7c199f22b48b67d6c99b13fbf4a374e73f039";
+          hash = "sha256-thJ/Olxvw9hIleR2jMfBmfIrSLZ9bJmxP79KN05z8Dk=";
         };
 
         beamDeps = [
@@ -519,7 +519,7 @@ let
         src = fetchHex {
           pkg = "ecto_sql";
           version = "${version}";
-          sha256 = "e5f36e3d736b99c7fee3e631333b8394ade4bafe9d96d35669fca2d81c2be928";
+          hash = "sha256-5fNuPXNrmcf+4+YxMzuDlK3kuv6dltNWafyi2Bwr6Sg=";
         };
 
         beamDeps = [
@@ -537,7 +537,7 @@ let
         src = fetchHex {
           pkg = "eimp";
           version = "${version}";
-          sha256 = "501133f3112079b92d9e22da8b88bf4f0e13d4d67ae9c15c42c30bd25ceb83b6";
+          hash = "sha256-UBEz8xEgebktniLai4i/Tw4T1NZ66cFcQsML0lzrg7Y=";
         };
 
         beamDeps = [ p1_utils ];
@@ -550,7 +550,7 @@ let
         src = fetchHex {
           pkg = "elixir_make";
           version = "${version}";
-          sha256 = "7a71945b913d37ea89b06966e1342c85cfe549b15e6d6d081e8081c493062c07";
+          hash = "sha256-enGUW5E9N+qJsGlm4TQshc/lSbFebW0IHoCBxJMGLAc=";
         };
 
         beamDeps = [
@@ -566,7 +566,7 @@ let
         src = fetchHex {
           pkg = "erlex";
           version = "${version}";
-          sha256 = "2ed2e25711feb44d52b17d2780eabf998452f6efda104877a3881c2f8c0c0c75";
+          hash = "sha256-LtLiVxH+tE1SsX0ngOq/mYRS9u/aEEh3o4gcL4wMDHU=";
         };
 
         beamDeps = [ ];
@@ -579,7 +579,7 @@ let
         src = fetchHex {
           pkg = "esbuild";
           version = "${version}";
-          sha256 = "f183a0b332d963c4cfaf585477695ea59eef9a6f2204fdd0efa00e099694ffe5";
+          hash = "sha256-8YOgszLZY8TPr1hUd2lepZ7vmm8iBP3Q76AOCZaU/+U=";
         };
 
         beamDeps = [ castore ];
@@ -592,7 +592,7 @@ let
         src = fetchHex {
           pkg = "eternal";
           version = "${version}";
-          sha256 = "2c9fe32b9c3726703ba5e1d43a1d255a4f3f2d8f8f9bc19f094c7cb1a7a9e782";
+          hash = "sha256-LJ/jK5w3JnA7peHUOh0lWk8/LY+Pm8GfCUx8saep54I=";
         };
 
         beamDeps = [ ];
@@ -605,7 +605,7 @@ let
         src = fetchHex {
           pkg = "ex_aws";
           version = "${version}";
-          sha256 = "3e6c776703c9076001fbe1f7c049535f042cb2afa0d2cbd3b47cbc4e92ac0d10";
+          hash = "sha256-Pmx3ZwPJB2AB++H3wElTXwQssq+g0svTtHy8TpKsDRA=";
         };
 
         beamDeps = [
@@ -622,7 +622,7 @@ let
         src = fetchHex {
           pkg = "ex_aws_s3";
           version = "${version}";
-          sha256 = "4f09dd372cc386550e484808c5ac5027766c8d0cd8271ccc578b82ee6ef4f3b8";
+          hash = "sha256-TwndNyzDhlUOSEgIxaxQJ3ZsjQzYJxzMV4uC7m7087g=";
         };
 
         beamDeps = [
@@ -638,7 +638,7 @@ let
         src = fetchHex {
           pkg = "ex_const";
           version = "${version}";
-          sha256 = "96fd346610cc992b8f896ed26a98be82ac4efb065a0578f334a32d60a3ba9767";
+          hash = "sha256-lv00ZhDMmSuPiW7Sapi+gqxO+wZaBXjzNKMtYKO6l2c=";
         };
 
         beamDeps = [ ];
@@ -651,7 +651,7 @@ let
         src = fetchHex {
           pkg = "ex_doc";
           version = "${version}";
-          sha256 = "3178c3a407c557d8343479e1ff117a96fd31bafe52a039079593fb0524ef61b0";
+          hash = "sha256-MXjDpAfFV9g0NHnh/xF6lv0xuv5SoDkHlZP7BSTvYbA=";
         };
 
         beamDeps = [
@@ -668,7 +668,7 @@ let
         src = fetchHex {
           pkg = "ex_machina";
           version = "${version}";
-          sha256 = "419aa7a39bde11894c87a615c4ecaa52d8f107bbdd81d810465186f783245bf8";
+          hash = "sha256-QZqno5veEYlMh6YVxOyqUtjxB7vdgdgQRlGG94MkW/g=";
         };
 
         beamDeps = [
@@ -684,7 +684,7 @@ let
         src = fetchHex {
           pkg = "ex_syslogger";
           version = "${version}";
-          sha256 = "ab9fab4136dbc62651ec6f16fa4842f10cf02ab4433fa3d0976c01be99398399";
+          hash = "sha256-q5+rQTbbxiZR7G8W+khC8QzwKrRDP6PQl2wBvpk5g5k=";
         };
 
         beamDeps = [
@@ -700,7 +700,7 @@ let
         src = fetchHex {
           pkg = "exile";
           version = "${version}";
-          sha256 = "c62ee8fee565b5ac4a898d0dcd58d2b04fb5eec1655af1ddcc9eb582c6732c33";
+          hash = "sha256-xi7o/uVltaxKiY0NzVjSsE+17sFlWvHdzJ61gsZzLDM=";
         };
 
         beamDeps = [ elixir_make ];
@@ -713,7 +713,7 @@ let
         src = fetchHex {
           pkg = "expo";
           version = "${version}";
-          sha256 = "68a4233b0658a3d12ee00d27d37d856b1ba48607e7ce20fd376958d0ba6ce92b";
+          hash = "sha256-aKQjOwZYo9Eu4A0n032FaxukhgfnziD9N2lY0Lps6Ss=";
         };
 
         beamDeps = [ ];
@@ -726,7 +726,7 @@ let
         src = fetchHex {
           pkg = "fast_html";
           version = "${version}";
-          sha256 = "f18e3c7668f82d3ae0b15f48d48feeb257e28aa5ab1b0dbf781c7312e5da029d";
+          hash = "sha256-8Y48dmj4LTrgsV9I1I/uslfiiqWrGw2/eBxzEuXaAp0=";
         };
 
         beamDeps = [
@@ -742,7 +742,7 @@ let
         src = fetchHex {
           pkg = "fast_sanitize";
           version = "${version}";
-          sha256 = "e8ad286d10d0386e15d67d0ee125245ebcfbc7d7290b08712ba9013c8c5e56e2";
+          hash = "sha256-6K0obRDQOG4V1n0O4SUkXrz7x9cpCwhxK6kBPIxeVuI=";
         };
 
         beamDeps = [
@@ -758,7 +758,7 @@ let
         src = fetchHex {
           pkg = "file_system";
           version = "${version}";
-          sha256 = "41195edbfb562a593726eda3b3e8b103a309b733ad25f3d642ba49696bf715dc";
+          hash = "sha256-QRle2/tWKlk3Ju2js+ixA6MJtzOtJfPWQrpJaWv3Fdw=";
         };
 
         beamDeps = [ ];
@@ -771,7 +771,7 @@ let
         src = fetchHex {
           pkg = "finch";
           version = "${version}";
-          sha256 = "69f5045b042e531e53edc2574f15e25e735b522c37e2ddb766e15b979e03aa65";
+          hash = "sha256-afUEWwQuUx5T7cJXTxXiXnNbUiw34t23ZuFbl54DqmU=";
         };
 
         beamDeps = [
@@ -791,7 +791,7 @@ let
         src = fetchHex {
           pkg = "flake_id";
           version = "${version}";
-          sha256 = "31fc8090fde1acd267c07c36ea7365b8604055f897d3a53dd967658c691bd827";
+          hash = "sha256-MfyAkP3hrNJnwHw26nNluGBAVfiX06U92WdljGkb2Cc=";
         };
 
         beamDeps = [
@@ -807,7 +807,7 @@ let
         src = fetchHex {
           pkg = "floki";
           version = "${version}";
-          sha256 = "6b05289a8e9eac475f644f09c2e4ba7e19201fd002b89c28c1293e7bd16773d9";
+          hash = "sha256-awUomo6erEdfZE8JwuS6fhkgH9ACuJwowSk+e9Fnc9k=";
         };
 
         beamDeps = [ ];
@@ -820,7 +820,7 @@ let
         src = fetchHex {
           pkg = "gen_smtp";
           version = "${version}";
-          sha256 = "29bd14a88030980849c7ed2447b8db6d6c9278a28b11a44cafe41b791205440f";
+          hash = "sha256-Kb0UqIAwmAhJx+0kR7jbbWySeKKLEaRMr+QbeRIFRA8=";
         };
 
         beamDeps = [ ];
@@ -833,7 +833,7 @@ let
         src = fetchHex {
           pkg = "gettext";
           version = "${version}";
-          sha256 = "bdf75cdfcbe9e4622dd18e034b227d77dd17f0f133853a1c73b97b3d6c770e8b";
+          hash = "sha256-vfdc38vp5GIt0Y4DSyJ9d90X8PEzhTocc7l7PWx3Dos=";
         };
 
         beamDeps = [ expo ];
@@ -846,7 +846,7 @@ let
         src = fetchHex {
           pkg = "gun";
           version = "${version}";
-          sha256 = "a10bc8d6096b9502205022334f719cc9a08d9adcfbfc0dbee9ef31b56274a20b";
+          hash = "sha256-oQvI1glrlQIgUCIzT3GcyaCNmtz7/A2+6e8xtWJ0ogs=";
         };
 
         beamDeps = [ cowlib ];
@@ -859,7 +859,7 @@ let
         src = fetchHex {
           pkg = "hackney";
           version = "${version}";
-          sha256 = "af94d5c9f97857db257090a4a10e5426ecb6f4918aa5cc666798566ae14b65fd";
+          hash = "sha256-r5TVyfl4V9slcJCkoQ5UJuy29JGKpcxmZ5hWauFLZf0=";
         };
 
         beamDeps = [
@@ -880,7 +880,7 @@ let
         src = fetchHex {
           pkg = "hpax";
           version = "${version}";
-          sha256 = "bea06558cdae85bed075e6c036993d43cd54d447f76d8190a8db0dc5893fa2f1";
+          hash = "sha256-vqBlWM2uhb7QdebANpk9Q81U1Ef3bYGQqNsNxYk/ovE=";
         };
 
         beamDeps = [ ];
@@ -893,7 +893,7 @@ let
         src = fetchHex {
           pkg = "html_entities";
           version = "${version}";
-          sha256 = "c53ba390403485615623b9531e97696f076ed415e8d8058b1dbaa28181f4fdcc";
+          hash = "sha256-xTujkEA0hWFWI7lTHpdpbwdu1BXo2AWLHbqigYH0/cw=";
         };
 
         beamDeps = [ ];
@@ -906,7 +906,7 @@ let
         src = fetchHex {
           pkg = "http_signatures";
           version = "${version}";
-          sha256 = "f08aa9ac121829dae109d608d83c84b940ef2f183ae50f2dd1e9a8bc619d8be7";
+          hash = "sha256-8IqprBIYKdrhCdYI2DyEuUDvLxg65Q8t0emovGGdi+c=";
         };
 
         beamDeps = [ ];
@@ -919,7 +919,7 @@ let
         src = fetchHex {
           pkg = "httpoison";
           version = "${version}";
-          sha256 = "2bb350d26972e30c96e2ca74a1aaf8293d61d0742ff17f01e0279fef11599921";
+          hash = "sha256-K7NQ0mly4wyW4sp0oar4KT1h0HQv8X8B4Cef7xFZmSE=";
         };
 
         beamDeps = [ hackney ];
@@ -932,7 +932,7 @@ let
         src = fetchHex {
           pkg = "idna";
           version = "${version}";
-          sha256 = "92376eb7894412ed19ac475e4a86f7b413c1b9fbb5bd16dccd57934157944cea";
+          hash = "sha256-kjdut4lEEu0ZrEdeSob3tBPBufu1vRbczVeTQVeUTOo=";
         };
 
         beamDeps = [ unicode_util_compat ];
@@ -945,7 +945,7 @@ let
         src = fetchHex {
           pkg = "inet_cidr";
           version = "${version}";
-          sha256 = "d5b26da66603bb56c933c65214c72152f0de9a6ea53618b56d63302a68f6a90e";
+          hash = "sha256-1bJtpmYDu1bJM8ZSFMchUvDemm6lNhi1bWMwKmj2qQ4=";
         };
 
         beamDeps = [ ];
@@ -958,7 +958,7 @@ let
         src = fetchHex {
           pkg = "jason";
           version = "${version}";
-          sha256 = "c5eb0cab91f094599f94d55bc63409236a8ec69a21a67814529e8d5f6cc90b3b";
+          hash = "sha256-xesMq5HwlFmflNVbxjQJI2qOxpohpngUUp6NX2zJCzs=";
         };
 
         beamDeps = [ decimal ];
@@ -971,7 +971,7 @@ let
         src = fetchHex {
           pkg = "joken";
           version = "${version}";
-          sha256 = "5a95b05a71cd0b54abd35378aeb1d487a23a52c324fa7efdffc512b655b5aaa7";
+          hash = "sha256-WpWwWnHNC1Sr01N4rrHUh6I6UsMk+n79/8UStlW1qqc=";
         };
 
         beamDeps = [ jose ];
@@ -984,7 +984,7 @@ let
         src = fetchHex {
           pkg = "jose";
           version = "${version}";
-          sha256 = "6275cb75504f9c1e60eeacb771adfeee4905a9e182103aa59b53fed651ff9738";
+          hash = "sha256-YnXLdVBPnB5g7qy3ca3+7kkFqeGCEDqlm1P+1lH/lzg=";
         };
 
         beamDeps = [ ];
@@ -997,7 +997,7 @@ let
         src = fetchHex {
           pkg = "jumper";
           version = "${version}";
-          sha256 = "9b7782409021e01ab3c08270e26f36eb62976a38c1aa64b2eaf6348422f165e1";
+          hash = "sha256-m3eCQJAh4BqzwIJw4m8262KXajjBqmSy6vY0hCLxZeE=";
         };
 
         beamDeps = [ ];
@@ -1010,7 +1010,7 @@ let
         src = fetchHex {
           pkg = "linkify";
           version = "${version}";
-          sha256 = "3ef35a1377d47c25506e07c1c005ea9d38d700699d92ee92825f024434258177";
+          hash = "sha256-PvNaE3fUfCVQbgfBwAXqnTjXAGmdku6Sgl8CRDQlgXc=";
         };
 
         beamDeps = [ ];
@@ -1023,7 +1023,7 @@ let
         src = fetchHex {
           pkg = "logger_backends";
           version = "${version}";
-          sha256 = "1faceb3e7ec3ef66a8f5746c5afd020e63996df6fd4eb8cdb789e5665ae6c9ce";
+          hash = "sha256-H6zrPn7D72ao9XRsWv0CDmOZbfb9TrjNt4nlZlrmyc4=";
         };
 
         beamDeps = [ ];
@@ -1036,7 +1036,7 @@ let
         src = fetchHex {
           pkg = "mail";
           version = "${version}";
-          sha256 = "1db701e89865c1d5fa296b2b57b1cd587587cca8d8a1a22892b35ef5a8e352a6";
+          hash = "sha256-HbcB6JhlwdX6KWsrV7HNWHWHzKjYoaIokrNe9ajjUqY=";
         };
 
         beamDeps = [ ];
@@ -1049,7 +1049,7 @@ let
         src = fetchHex {
           pkg = "majic";
           version = "${version}";
-          sha256 = "7905858f76650d49695f14ea55cd9aaaee0c6654fa391671d4cf305c275a0a9e";
+          hash = "sha256-eQWFj3ZlDUlpXxTqVc2aqu4MZlT6ORZx1M8wXCdaCp4=";
         };
 
         beamDeps = [
@@ -1067,7 +1067,7 @@ let
         src = fetchHex {
           pkg = "makeup";
           version = "${version}";
-          sha256 = "cfa158c02d3f5c0c665d0af11512fed3fba0144cf1aadee0f2ce17747fba2ca9";
+          hash = "sha256-z6FYwC0/XAxmXQrxFRL+0/ugFEzxqt7g8s4XdH+6LKk=";
         };
 
         beamDeps = [ nimble_parsec ];
@@ -1080,7 +1080,7 @@ let
         src = fetchHex {
           pkg = "makeup_elixir";
           version = "${version}";
-          sha256 = "f2438b1a80eaec9ede832b5c41cd4f373b38fd7aa33e3b22d9db79e640cbde11";
+          hash = "sha256-8kOLGoDq7J7egytcQc1PNzs4/XqjPjsi2dt55kDL3hE=";
         };
 
         beamDeps = [ makeup ];
@@ -1093,7 +1093,7 @@ let
         src = fetchHex {
           pkg = "makeup_erlang";
           version = "${version}";
-          sha256 = "b78dc853d2e670ff6390b605d807263bf606da3c82be37f9d7f68635bd886fc9";
+          hash = "sha256-t43IU9LmcP9jkLYF2AcmO/YG2jyCvjf51/aGNb2Ib8k=";
         };
 
         beamDeps = [ makeup ];
@@ -1106,7 +1106,7 @@ let
         src = fetchHex {
           pkg = "meck";
           version = "${version}";
-          sha256 = "81344f561357dc40a8344afa53767c32669153355b626ea9fcbc8da6b3045826";
+          hash = "sha256-gTRPVhNX3ECoNEr6U3Z8MmaRUzVbYm6p/LyNprMEWCY=";
         };
 
         beamDeps = [ ];
@@ -1119,7 +1119,7 @@ let
         src = fetchHex {
           pkg = "metrics";
           version = "${version}";
-          sha256 = "69b09adddc4f74a40716ae54d140f93beb0fb8978d8636eaded0c31b6f099f16";
+          hash = "sha256-abCa3dxPdKQHFq5U0UD5O+sPuJeNhjbq3tDDG28JnxY=";
         };
 
         beamDeps = [ ];
@@ -1132,7 +1132,7 @@ let
         src = fetchHex {
           pkg = "mime";
           version = "${version}";
-          sha256 = "31a1a8613f8321143dde1dafc36006a17d28d02bdfecb9e95a880fa7aabd19a7";
+          hash = "sha256-MaGoYT+DIRQ93h2vw2AGoX0o0Cvf7LnpWogPp6q9Gac=";
         };
 
         beamDeps = [ ];
@@ -1145,7 +1145,7 @@ let
         src = fetchHex {
           pkg = "mimerl";
           version = "${version}";
-          sha256 = "a1e15a50d1887217de95f0b9b0793e32853f7c258a5cd227650889b38839fe9d";
+          hash = "sha256-oeFaUNGIchfelfC5sHk+MoU/fCWKXNInZQiJs4g5/p0=";
         };
 
         beamDeps = [ ];
@@ -1158,7 +1158,7 @@ let
         src = fetchHex {
           pkg = "mint";
           version = "${version}";
-          sha256 = "4fc518dcc191d02f433393a72a7ba3f6f94b101d094cb6bf532ea54c89423780";
+          hash = "sha256-T8UY3MGR0C9DM5OnKnuj9vlLEB0JTLa/Uy6lTIlCN4A=";
         };
 
         beamDeps = [
@@ -1174,7 +1174,7 @@ let
         src = fetchHex {
           pkg = "mochiweb";
           version = "${version}";
-          sha256 = "16j8cfn3hq0g474xc5xl8nk2v46hwvwpfwi9rkzavnsbaqg2ngmr";
+          hash = "sha256-uT4rHlZL263+zClyd/nm0JAtpkW0F9bJIQ9gOKxjSJo=";
         };
 
         beamDeps = [ ];
@@ -1187,7 +1187,7 @@ let
         src = fetchHex {
           pkg = "mock";
           version = "${version}";
-          sha256 = "7fa82364c97617d79bb7d15571193fc0c4fe5afd0c932cef09426b3ee6fe2022";
+          hash = "sha256-f6gjZMl2F9ebt9FVcRk/wMT+Wv0MkyzvCUJrPub+ICI=";
         };
 
         beamDeps = [ meck ];
@@ -1200,7 +1200,7 @@ let
         src = fetchHex {
           pkg = "mogrify";
           version = "${version}";
-          sha256 = "0189b1e1de27455f2b9ae8cf88239cefd23d38de9276eb5add7159aea51731e6";
+          hash = "sha256-AYmx4d4nRV8rmujPiCOc79I9ON6Sduta3XFZrqUXMeY=";
         };
 
         beamDeps = [ ];
@@ -1213,7 +1213,7 @@ let
         src = fetchHex {
           pkg = "mox";
           version = "${version}";
-          sha256 = "d44474c50be02d5b72131070281a5d3895c0e7a95c780e90bc0cfe712f633a13";
+          hash = "sha256-1ER0xQvgLVtyExBwKBpdOJXA56lceA6QvAz+cS9jOhM=";
         };
 
         beamDeps = [ ];
@@ -1226,7 +1226,7 @@ let
         src = fetchHex {
           pkg = "mua";
           version = "${version}";
-          sha256 = "7fe861a87fcc06a980d3941bbcb2634e5f0f30fd6ad15ef6c0423ff9dc7e46de";
+          hash = "sha256-f+hhqH/MBqmA05QbvLJjTl8PMP1q0V72wEI/+dx+Rt4=";
         };
 
         beamDeps = [ castore ];
@@ -1239,7 +1239,7 @@ let
         src = fetchHex {
           pkg = "multipart";
           version = "${version}";
-          sha256 = "3c5604bc2fb17b3137e5d2abdf5dacc2647e60c5cc6634b102cf1aef75a06f0a";
+          hash = "sha256-PFYEvC+xezE35dKr312swmR+YMXMZjSxAs8a73Wgbwo=";
         };
 
         beamDeps = [ mime ];
@@ -1252,7 +1252,7 @@ let
         src = fetchHex {
           pkg = "nimble_options";
           version = "${version}";
-          sha256 = "821b2470ca9442c4b6984882fe9bb0389371b8ddec4d45a9504f00a66f650b44";
+          hash = "sha256-ghskcMqUQsS2mEiC/puwOJNxuN3sTUWpUE8Apm9lC0Q=";
         };
 
         beamDeps = [ ];
@@ -1265,7 +1265,7 @@ let
         src = fetchHex {
           pkg = "nimble_parsec";
           version = "${version}";
-          sha256 = "27eac315a94909d4dc68bc07a4a83e06c8379237c5ea528a9acff4ca1c873c52";
+          hash = "sha256-J+rDFalJCdTcaLwHpKg+Bsg3kjfF6lKKms/0yhyHPFI=";
         };
 
         beamDeps = [ ];
@@ -1278,7 +1278,7 @@ let
         src = fetchHex {
           pkg = "nimble_pool";
           version = "${version}";
-          sha256 = "1c715055095d3f2705c4e236c18b618420a35490da94149ff8b580a2144f653f";
+          hash = "sha256-HHFQVQldPycFxOI2wYthhCCjVJDalBSf+LWAohRPZT8=";
         };
 
         beamDeps = [ ];
@@ -1291,7 +1291,7 @@ let
         src = fetchHex {
           pkg = "oban";
           version = "${version}";
-          sha256 = "36ca6ca84ef6518f9c2c759ea88efd438a3c81d667ba23b02b062a0aa785475e";
+          hash = "sha256-NspsqE72UY+cLHWeqI79Q4o8gdZnuiOwKwYqCqeFR14=";
         };
 
         beamDeps = [
@@ -1309,7 +1309,7 @@ let
         src = fetchHex {
           pkg = "oban_live_dashboard";
           version = "${version}";
-          sha256 = "16dc4ce9c9a95aa2e655e35ed4e675652994a8def61731a18af85e230e1caa63";
+          hash = "sha256-FtxM6cmpWqLmVeNe1OZ1ZSmUqN72FzGhivheIw4cqmM=";
         };
 
         beamDeps = [
@@ -1325,7 +1325,7 @@ let
         src = fetchHex {
           pkg = "octo_fetch";
           version = "${version}";
-          sha256 = "cf8be6f40cd519d7000bb4e84adcf661c32e59369ca2827c4e20042eda7a7fc6";
+          hash = "sha256-z4vm9AzVGdcAC7ToStz2YcMuWTacooJ8TiAELtp6f8Y=";
         };
 
         beamDeps = [
@@ -1341,7 +1341,7 @@ let
         src = fetchHex {
           pkg = "open_api_spex";
           version = "${version}";
-          sha256 = "aa3e6dcfc0ad6a02596b2172662da21c9dd848dac145ea9e603f54e3d81b8d2b";
+          hash = "sha256-qj5tz8CtagJZayFyZi2iHJ3YSNrBReqeYD9U49gbjSs=";
         };
 
         beamDeps = [
@@ -1358,7 +1358,7 @@ let
         src = fetchHex {
           pkg = "parse_trans";
           version = "${version}";
-          sha256 = "620a406ce75dada827b82e453c19cf06776be266f5a67cff34e1ef2cbb60e49a";
+          hash = "sha256-YgpAbOddragnuC5FPBnPBndr4mb1pnz/NOHvLLtg5Jo=";
         };
 
         beamDeps = [ ];
@@ -1371,7 +1371,7 @@ let
         src = fetchHex {
           pkg = "pbkdf2_elixir";
           version = "${version}";
-          sha256 = "d3b40a4a4630f0b442f19eca891fcfeeee4c40871936fed2f68e1c4faa30481f";
+          hash = "sha256-07QKSkYw8LRC8Z7KiR/P7u5MQIcZNv7S9o4cT6owSB8=";
         };
 
         beamDeps = [ comeonin ];
@@ -1384,7 +1384,7 @@ let
         src = fetchHex {
           pkg = "phoenix_ecto";
           version = "${version}";
-          sha256 = "d36c401206f3011fefd63d04e8ef626ec8791975d9d107f9a0817d426f61ac07";
+          hash = "sha256-02xAEgbzAR/v1j0E6O9ibsh5GXXZ0Qf5oIF9Qm9hrAc=";
         };
 
         beamDeps = [
@@ -1401,7 +1401,7 @@ let
         src = fetchHex {
           pkg = "phoenix_html";
           version = "${version}";
-          sha256 = "0249d3abec3714aff3415e7ee3d9786cb325be3151e6c4b3021502c585bf53fb";
+          hash = "sha256-AknTq+w3FK/zQV5+49l4bLMlvjFR5sSzAhUCxYW/U/s=";
         };
 
         beamDeps = [ plug ];
@@ -1414,7 +1414,7 @@ let
         src = fetchHex {
           pkg = "phoenix_live_dashboard";
           version = "${version}";
-          sha256 = "f9470a0a8bae4f56430a23d42f977b5a6205fdba6559d76f932b876bfaec652d";
+          hash = "sha256-+UcKCouuT1ZDCiPUL5d7WmIF/bplWddvkyuHa/rsZS0=";
         };
 
         beamDeps = [
@@ -1433,7 +1433,7 @@ let
         src = fetchHex {
           pkg = "phoenix_live_reload";
           version = "${version}";
-          sha256 = "766796676e5f558dbae5d1bdb066849673e956005e3730dfd5affd7a6da4abac";
+          hash = "sha256-dmeWZ25fVY265dG9sGaElnPpVgBeNzDf1a/9em2kq6w=";
         };
 
         beamDeps = [
@@ -1449,7 +1449,7 @@ let
         src = fetchHex {
           pkg = "phoenix_live_view";
           version = "${version}";
-          sha256 = "b2eaa0dd3cfb9bd7fb949b88217df9f25aed915e986a28ad5c8a0d054e7ca9d3";
+          hash = "sha256-suqg3Tz7m9f7lJuIIX358lrtkV6YaiitXIoNBU58qdM=";
         };
 
         beamDeps = [
@@ -1469,7 +1469,7 @@ let
         src = fetchHex {
           pkg = "phoenix_pubsub";
           version = "${version}";
-          sha256 = "bba06bc1dcfd8cb086759f0edc94a8ba2bc8896d5331a1e2c2902bf8e36ee502";
+          hash = "sha256-u6Brwdz9jLCGdZ8O3JSouivIiW1TMaHiwpAr+ONu5QI=";
         };
 
         beamDeps = [ ];
@@ -1482,7 +1482,7 @@ let
         src = fetchHex {
           pkg = "phoenix_swoosh";
           version = "${version}";
-          sha256 = "4000eeba3f9d7d1a6bf56d2bd56733d5cadf41a7f0d8ffe5bb67e7d667e204a2";
+          hash = "sha256-QADuuj+dfRpr9W0r1Wcz1crfQafw2P/lu2fn1mfiBKI=";
         };
 
         beamDeps = [
@@ -1502,7 +1502,7 @@ let
         src = fetchHex {
           pkg = "phoenix_template";
           version = "${version}";
-          sha256 = "2c0c81f0e5c6753faf5cca2f229c9709919aba34fab866d3bc05060c9c444206";
+          hash = "sha256-LAyB8OXGdT+vXMovIpyXCZGaujT6uGbTvAUGDJxEQgY=";
         };
 
         beamDeps = [ phoenix_html ];
@@ -1515,7 +1515,7 @@ let
         src = fetchHex {
           pkg = "phoenix_view";
           version = "${version}";
-          sha256 = "4e992022ce14f31fe57335db27a28154afcc94e9983266835bb3040243eb620b";
+          hash = "sha256-TpkgIs4U8x/lczXbJ6KBVK/MlOmYMmaDW7MEAkPrYgs=";
         };
 
         beamDeps = [
@@ -1531,7 +1531,7 @@ let
         src = fetchHex {
           pkg = "plug";
           version = "${version}";
-          sha256 = "a13ff6b9006b03d7e33874945b2755253841b238c34071ed85b0e86057f8cddc";
+          hash = "sha256-oT/2uQBrA9fjOHSUWydVJThBsjjDQHHthbDoYFf4zdw=";
         };
 
         beamDeps = [
@@ -1548,7 +1548,7 @@ let
         src = fetchHex {
           pkg = "plug_cowboy";
           version = "${version}";
-          sha256 = "02dbd5f9ab571b864ae39418db7811618506256f6d13b4a45037e5fe78dc5de3";
+          hash = "sha256-AtvV+atXG4ZK45QY23gRYYUGJW9tE7SkUDfl/njcXeM=";
         };
 
         beamDeps = [
@@ -1565,7 +1565,7 @@ let
         src = fetchHex {
           pkg = "plug_crypto";
           version = "${version}";
-          sha256 = "131216a4b030b8f8ce0f26038bc4421ae60e4bb95c5cf5395e1421437824c4fa";
+          hash = "sha256-ExIWpLAwuPjODyYDi8RCGuYOS7lcXPU5XhQhQ3gkxPo=";
         };
 
         beamDeps = [ ];
@@ -1578,7 +1578,7 @@ let
         src = fetchHex {
           pkg = "plug_static_index_html";
           version = "${version}";
-          sha256 = "79fd4fcf34d110605c26560cbae8f23c603ec4158c08298bd4360fdea90bb5cf";
+          hash = "sha256-ef1PzzTREGBcJlYMuujyPGA+xBWMCCmL1DYP3qkLtc8=";
         };
 
         beamDeps = [ plug ];
@@ -1591,7 +1591,7 @@ let
         src = fetchHex {
           pkg = "poison";
           version = "${version}";
-          sha256 = "fec8660eb7733ee4117b85f55799fd3833eb769a6df71ccf8903e8dc5447cfce";
+          hash = "sha256-/shmDrdzPuQRe4X1V5n9ODPrdppt9xzPiQPo3FRHz84=";
         };
 
         beamDeps = [ ];
@@ -1604,7 +1604,7 @@ let
         src = fetchHex {
           pkg = "poolboy";
           version = "${version}";
-          sha256 = "dad79704ce5440f3d5a3681c8590b9dc25d1a561e8f5a9c995281012860901e3";
+          hash = "sha256-2teXBM5UQPPVo2gchZC53CXRpWHo9anJlSgQEoYJAeM=";
         };
 
         beamDeps = [ ];
@@ -1617,7 +1617,7 @@ let
         src = fetchHex {
           pkg = "postgrex";
           version = "${version}";
-          sha256 = "50b8b11afbb2c4095a3ba675b4f055c416d0f3d7de6633a595fc131a828a67eb";
+          hash = "sha256-ULixGvuyxAlaO6Z1tPBVxBbQ89feZjOllfwTGoKKZ+s=";
         };
 
         beamDeps = [
@@ -1634,7 +1634,7 @@ let
         src = fetchHex {
           pkg = "pot";
           version = "${version}";
-          sha256 = "78fe127f5a4f5f919d6ea5a2a671827bd53eb9d37e5b4128c0ad3df99856c2e0";
+          hash = "sha256-eP4Sf1pPX5GdbqWipnGCe9U+udN+W0EowK09+ZhWwuA=";
         };
 
         beamDeps = [ ];
@@ -1647,7 +1647,7 @@ let
         src = fetchHex {
           pkg = "prom_ex";
           version = "${version}";
-          sha256 = "01f3d4f69ec93068219e686cc65e58a29c42bea5429a8ff4e2121f19db178ee6";
+          hash = "sha256-AfPU9p7JMGghnmhsxl5YopxCvqVCmo/04hIfGdsXjuY=";
         };
 
         beamDeps = [
@@ -1674,7 +1674,7 @@ let
         src = fetchHex {
           pkg = "prometheus";
           version = "${version}";
-          sha256 = "2a99bb6dce85e238c7236fde6b0064f9834dc420ddbd962aac4ea2a3c3d59384";
+          hash = "sha256-Kpm7bc6F4jjHI2/eawBk+YNNxCDdvZYqrE6io8PVk4Q=";
         };
 
         beamDeps = [ quantile_estimator ];
@@ -1687,7 +1687,7 @@ let
         src = fetchHex {
           pkg = "prometheus_ecto";
           version = "${version}";
-          sha256 = "8d66289f77f913b37eda81fd287340c17e61a447549deb28efc254532b2bed82";
+          hash = "sha256-jWYon3f5E7N+2oH9KHNAwX5hpEdUneso78JUUysr7YI=";
         };
 
         beamDeps = [
@@ -1703,7 +1703,7 @@ let
         src = fetchHex {
           pkg = "prometheus_plugs";
           version = "${version}";
-          sha256 = "0273a6483ccb936d79ca19b0ab629aef0dba958697c94782bb728b920dfc6a79";
+          hash = "sha256-AnOmSDzLk215yhmwq2Ka7w26lYaXyUeCu3KLkg38ank=";
         };
 
         beamDeps = [
@@ -1720,7 +1720,7 @@ let
         src = fetchHex {
           pkg = "quantile_estimator";
           version = "${version}";
-          sha256 = "282a8a323ca2a845c9e6f787d166348f776c1d4a41ede63046d72d422e3da946";
+          hash = "sha256-KCqKMjyiqEXJ5veH0WY0j3dsHUpB7eYwRtctQi49qUY=";
         };
 
         beamDeps = [ ];
@@ -1733,7 +1733,7 @@ let
         src = fetchHex {
           pkg = "ranch";
           version = "${version}";
-          sha256 = "49fbcfd3682fab1f5d109351b61257676da1a2fdbe295904176d5e521a2ddfe5";
+          hash = "sha256-SfvP02gvqx9dEJNRthJXZ22hov2+KVkEF21eUhot3+U=";
         };
 
         beamDeps = [ ];
@@ -1746,7 +1746,7 @@ let
         src = fetchHex {
           pkg = "recon";
           version = "${version}";
-          sha256 = "e9ab01ac7fc8572e41eb59385efeb3fb0ff5bf02103816535bacaedf327d0263";
+          hash = "sha256-6asBrH/IVy5B61k4Xv6z+w/1vwIQOBZTW6yu3zJ9AmM=";
         };
 
         beamDeps = [ ];
@@ -1759,7 +1759,7 @@ let
         src = fetchHex {
           pkg = "rustler";
           version = "${version}";
-          sha256 = "9ef1abb6a7dda35c47cfc649e6a5a61663af6cf842a55814a554a84607dee389";
+          hash = "sha256-nvGrtqfdo1xHz8ZJ5qWmFmOvbPhCpVgUpVSoRgfe44k=";
         };
 
         beamDeps = [
@@ -1775,7 +1775,7 @@ let
         src = fetchHex {
           pkg = "sleeplocks";
           version = "${version}";
-          sha256 = "9fe5d048c5b781d6305c1a3a0f40bb3dfc06f49bf40571f3d2d0c57eaa7f59a5";
+          hash = "sha256-n+XQSMW3gdYwXBo6D0C7PfwG9Jv0BXHz0tDFfqp/WaU=";
         };
 
         beamDeps = [ ];
@@ -1788,7 +1788,7 @@ let
         src = fetchHex {
           pkg = "ssl_verify_fun";
           version = "${version}";
-          sha256 = "fe4c190e8f37401d30167c8c405eda19469f34577987c76dde613e838bbc67f8";
+          hash = "sha256-/kwZDo83QB0wFnyMQF7aGUafNFd5h8dt3mE+g4u8Z/g=";
         };
 
         beamDeps = [ ];
@@ -1801,7 +1801,7 @@ let
         src = fetchHex {
           pkg = "statistex";
           version = "${version}";
-          sha256 = "ff9d8bee7035028ab4742ff52fc80a2aa35cece833cf5319009b52f1b5a86c27";
+          hash = "sha256-/52L7nA1Aoq0dC/1L8gKKqNc7Ogzz1MZAJtS8bWobCc=";
         };
 
         beamDeps = [ ];
@@ -1814,7 +1814,7 @@ let
         src = fetchHex {
           pkg = "sweet_xml";
           version = "${version}";
-          sha256 = "e7c4b0bdbf460c928234951def54fe87edf1a170f6896675443279e2dbeba167";
+          hash = "sha256-58Swvb9GDJKCNJUd71T+h+3xoXD2iWZ1RDJ54tvroWc=";
         };
 
         beamDeps = [ ];
@@ -1827,7 +1827,7 @@ let
         src = fetchHex {
           pkg = "swoosh";
           version = "${version}";
-          sha256 = "878b1a7a6c10ebbf725a3349363f48f79c5e3d792eb621643b0d276a38acc0a6";
+          hash = "sha256-h4saemwQ679yWjNJNj9I95xePXkutiFkOw0najiswKY=";
         };
 
         beamDeps = [
@@ -1855,7 +1855,7 @@ let
         src = fetchHex {
           pkg = "syslog";
           version = "${version}";
-          sha256 = "4c6a41373c7e20587be33ef841d3de6f3beba08519809329ecc4d27b15b659e1";
+          hash = "sha256-TGpBNzx+IFh74z74QdPebzvroIUZgJMp7MTSexW2WeE=";
         };
 
         beamDeps = [ ];
@@ -1868,7 +1868,7 @@ let
         src = fetchHex {
           pkg = "table_rex";
           version = "${version}";
-          sha256 = "c35c4d5612ca49ebb0344ea10387da4d2afe278387d4019e4d8111e815df8f55";
+          hash = "sha256-w1xNVhLKSeuwNE6hA4faTSr+J4OH1AGeTYER6BXfj1U=";
         };
 
         beamDeps = [ ];
@@ -1881,7 +1881,7 @@ let
         src = fetchHex {
           pkg = "telemetry";
           version = "${version}";
-          sha256 = "73bc09fa59b4a0284efb4624335583c528e07ec9ae76aca96ea0673850aec57a";
+          hash = "sha256-c7wJ+lm0oChO+0YkM1WDxSjgfsmudqypbqBnOFCuxXo=";
         };
 
         beamDeps = [ ];
@@ -1894,7 +1894,7 @@ let
         src = fetchHex {
           pkg = "telemetry_metrics";
           version = "${version}";
-          sha256 = "9b43db0dc33863930b9ef9d27137e78974756f5f198cae18409970ed6fa5b561";
+          hash = "sha256-m0PbDcM4Y5MLnvnScTfniXR1b18ZjK4YQJlw7W+ltWE=";
         };
 
         beamDeps = [ telemetry ];
@@ -1907,7 +1907,7 @@ let
         src = fetchHex {
           pkg = "telemetry_metrics_prometheus_core";
           version = "${version}";
-          sha256 = "9cba950e1c4733468efbe3f821841f34ac05d28e7af7798622f88ecdbbe63ea3";
+          hash = "sha256-nLqVDhxHM0aO++P4IYQfNKwF0o5693mGIviOzbvmPqM=";
         };
 
         beamDeps = [
@@ -1923,7 +1923,7 @@ let
         src = fetchHex {
           pkg = "telemetry_poller";
           version = "${version}";
-          sha256 = "b3a24eafd66c3f42da30fc3ca7dda1e9d546c12250a2d60d7b81d264fbec4f6e";
+          hash = "sha256-s6JOr9ZsP0LaMPw8p92h6dVGwSJQotYNe4HSZPvsT24=";
         };
 
         beamDeps = [ telemetry ];
@@ -1936,7 +1936,7 @@ let
         src = fetchHex {
           pkg = "tesla";
           version = "${version}";
-          sha256 = "b83ab5d4c2d202e1ea2b7e17a49f788d49a699513d7c4f08f2aef2c281be69db";
+          hash = "sha256-uDq11MLSAuHqK34XpJ94jUmmmVE9fE8I8q7ywoG+ads=";
         };
 
         beamDeps = [
@@ -1959,7 +1959,7 @@ let
         src = fetchHex {
           pkg = "thousand_island";
           version = "${version}";
-          sha256 = "2be6954916fdfe4756af3239fb6b6d75d0b8063b5df03ba76fd8a4c87849e180";
+          hash = "sha256-K+aVSRb9/kdWrzI5+2ttddC4Bjtd8Dunb9ikyHhJ4YA=";
         };
 
         beamDeps = [ telemetry ];
@@ -1972,7 +1972,7 @@ let
         src = fetchHex {
           pkg = "timex";
           version = "${version}";
-          sha256 = "0ec4b09f25fe311321f9fc04144a7e3affe48eb29481d7a5583849b6c4dfa0a7";
+          hash = "sha256-DsSwnyX+MRMh+fwEFEp+Ov/kjrKUgdelWDhJtsTfoKc=";
         };
 
         beamDeps = [
@@ -1989,7 +1989,7 @@ let
         src = fetchHex {
           pkg = "toml";
           version = "${version}";
-          sha256 = "0690246a2478c1defd100b0c9b89b4ea280a22be9a7b313a8a058a2408a2fa70";
+          hash = "sha256-BpAkaiR4wd79EAsMm4m06igKIr6aezE6igWKJAii+nA=";
         };
 
         beamDeps = [ ];
@@ -2002,7 +2002,7 @@ let
         src = fetchHex {
           pkg = "trailing_format_plug";
           version = "${version}";
-          sha256 = "bd4fde4c15f3e993a999e019d64347489b91b7a9096af68b2bdadd192afa693f";
+          hash = "sha256-vU/eTBXz6ZOpmeAZ1kNHSJuRt6kJavaLK9rdGSr6aT8=";
         };
 
         beamDeps = [ plug ];
@@ -2015,7 +2015,7 @@ let
         src = fetchHex {
           pkg = "tzdata";
           version = "${version}";
-          sha256 = "55519aa2a99e5d2095c1e61cc74c9be69688f8ab75c27da724eb8279ff402a5a";
+          hash = "sha256-VVGaoqmeXSCVweYcx0yb5paI+Kt1wn2nJOuCef9AKlo=";
         };
 
         beamDeps = [ hackney ];
@@ -2028,7 +2028,7 @@ let
         src = fetchHex {
           pkg = "ueberauth";
           version = "${version}";
-          sha256 = "0bccf73e2ffd6337971340832947ba232877aa8122dba4c95be9f729c8987377";
+          hash = "sha256-C8z3Pi/9YzeXE0CDKUe6Iyh3qoEi26TJW+n3KciYc3c=";
         };
 
         beamDeps = [ plug ];
@@ -2041,7 +2041,7 @@ let
         src = fetchHex {
           pkg = "unicode_util_compat";
           version = "${version}";
-          sha256 = "25eee6d67df61960cf6a794239566599b09e17e668d3700247bc498638152521";
+          hash = "sha256-Je7m1n32GWDPanlCOVZlmbCeF+Zo03ACR7xJhjgVJSE=";
         };
 
         beamDeps = [ ];
@@ -2054,7 +2054,7 @@ let
         src = fetchHex {
           pkg = "unsafe";
           version = "${version}";
-          sha256 = "b485231683c3ab01a9cd44cb4a79f152c6f3bb87358439c6f68791b85c2df675";
+          hash = "sha256-tIUjFoPDqwGpzUTLSnnxUsbzu4c1hDnG9oeRuFwt9nU=";
         };
 
         beamDeps = [ ];
@@ -2067,7 +2067,7 @@ let
         src = fetchHex {
           pkg = "vix";
           version = "${version}";
-          sha256 = "71b0a79ae7f199cacfc8e679b0e4ba25ee47dc02e182c5b9097efb29fbe14efd";
+          hash = "sha256-cbCnmufxmcrPyOZ5sOS6Je5H3ALhgsW5CX77KfvhTv0=";
         };
 
         beamDeps = [
@@ -2084,7 +2084,7 @@ let
         src = fetchHex {
           pkg = "web_push_encryption";
           version = "${version}";
-          sha256 = "4f82b2e57622fb9337559058e8797cb0df7e7c9790793bdc4e40bc895f70e2a2";
+          hash = "sha256-T4Ky5XYi+5M3VZBY6Hl8sN9+fJeQeTvcTkC8iV9w4qI=";
         };
 
         beamDeps = [
@@ -2100,7 +2100,7 @@ let
         src = fetchHex {
           pkg = "websock";
           version = "${version}";
-          sha256 = "6105453d7fac22c712ad66fab1d45abdf049868f253cf719b625151460b8b453";
+          hash = "sha256-YQVFPX+sIscSrWb6sdRavfBJho8lPPcZtiUVFGC4tFM=";
         };
 
         beamDeps = [ ];
@@ -2113,7 +2113,7 @@ let
         src = fetchHex {
           pkg = "websock_adapter";
           version = "${version}";
-          sha256 = "e04378d26b0af627817ae84c92083b7e97aca3121196679b73c73b99d0d133ea";
+          hash = "sha256-4EN40msK9ieBeuhMkgg7fpesoxIRlmebc8c7mdDRM+o=";
         };
 
         beamDeps = [
@@ -2131,7 +2131,7 @@ let
         src = fetchHex {
           pkg = "websockex";
           version = "${version}";
-          sha256 = "95f2e7072b85a3a4cc385602d42115b73ce0b74a9121d0d6dbbf557645ac53e4";
+          hash = "sha256-lfLnByuFo6TMOFYC1CEVtzzgt0qRIdDW279VdkWsU+Q=";
         };
 
         beamDeps = [ ];
