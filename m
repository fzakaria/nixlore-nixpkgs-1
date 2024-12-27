From: "crop" <crop_tech@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Update faust2.nix
Date: Fri, 27 Dec 2024 07:16:02 +0000
Message-ID: <368498.patch.050e28102112@nixpkgs.nixlore.dev>
In-Reply-To: <368498@nixpkgs.nixlore.dev>
References: <368498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368498/commits/050e281021124948e91657d70f4b359f1ee2e804
X-GitHub-Login: crop2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

faust: 2.74.6 -> 2.77.3

update version
---
 pkgs/applications/audio/faust/faust2.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
index a178dac8b47f..f255b33e9663 100644
--- a/pkgs/applications/audio/faust/faust2.nix
+++ b/pkgs/applications/audio/faust/faust2.nix
@@ -13,6 +13,7 @@
   libmicrohttpd,
   gnutls,
   libtasn1,
+  libxml2,
   p11-kit,
   vim,
   which,
@@ -24,13 +25,13 @@ with lib.strings;
 
 let
 
-  version = "2.74.6";
+  version = "2.77.3";
 
   src = fetchFromGitHub {
     owner = "grame-cncm";
     repo = "faust";
     rev = version;
-    hash = "sha256-0r7DjTrsNKZ5ZmWoA+Y9OXyJFUiUFZiPQb1skXXWYTw=";
+    hash = "";
     fetchSubmodules = true;
   };
 
@@ -73,6 +74,7 @@ let
         libtasn1
         p11-kit
         ncurses_static
+        libxml2
       ];
 
       passthru = { inherit wrap wrapWithBuildEnv faust2ApplBase; };
