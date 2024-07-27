From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] gnuradio3_9: try to fix build by disabling doxygen
Date: Sat, 27 Jul 2024 18:07:10 +0000
Message-ID: <330477.patch.d15b7226b3b1@nixpkgs.nixlore.dev>
In-Reply-To: <330477@nixpkgs.nixlore.dev>
References: <330477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330477/commits/d15b7226b3b1df0e6661bfeffbfa28ab5fcd6514
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encounteres an error gnuradio3_8 also experiences when volkExternal ==
volk (3.1.2).
---
 pkgs/applications/radio/gnuradio/3.9.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/radio/gnuradio/3.9.nix b/pkgs/applications/radio/gnuradio/3.9.nix
index 80be5b79c8aa..faa4d2e25f6b 100644
--- a/pkgs/applications/radio/gnuradio/3.9.nix
+++ b/pkgs/applications/radio/gnuradio/3.9.nix
@@ -11,7 +11,6 @@
 , boost
 , log4cpp
 , mpir
-, doxygen
 , python
 , codec2
 , gsm
@@ -70,10 +69,6 @@ let
         six
       ];
     };
-    doxygen = {
-      native = [ doxygen ];
-      cmakeEnableFlag = "DOXYGEN";
-    };
     man-pages = {
       cmakeEnableFlag = "MANPAGES";
     };
