From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] butt: 1.42.0 -> 1.44.0
Date: Thu, 05 Dec 2024 09:15:50 +0000
Message-ID: <362013.patch.40caf32dd979@nixpkgs.nixlore.dev>
In-Reply-To: <362013@nixpkgs.nixlore.dev>
References: <362013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362013/commits/40caf32dd979521be11bc8a432271f71405840cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add more patching to remove advertising.
---
 pkgs/by-name/bu/butt/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/butt/package.nix b/pkgs/by-name/bu/butt/package.nix
index 9e0938652e01..558d044d34d9 100644
--- a/pkgs/by-name/bu/butt/package.nix
+++ b/pkgs/by-name/bu/butt/package.nix
@@ -3,17 +3,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "butt";
-  version = "1.42.0";
+  version = "1.44.0";
 
   src = fetchurl {
     url = "https://danielnoethen.de/butt/release/${finalAttrs.version}/butt-${finalAttrs.version}.tar.gz";
-    hash = "sha256-/Y96Pq/3D37n/2JZdvcEQ1BBEtHlJ030QLesfNyBg2g=";
+    hash = "sha256-2RC0ChDbyhzjd+4jnBRuR0botIVQugpA1rUZm1yH4Kc=";
   };
 
   postPatch = ''
     # remove advertising
     substituteInPlace src/FLTK/flgui.cpp \
-      --replace 'idata_radio_co_badge, 124, 61, 4,' 'nullptr, 0, 0, 0,'
+      --replace-fail 'idata_radio_co_badge, 124, 61, 4,' 'nullptr, 0, 0, 0,'
+    substituteInPlace src/FLTK/fl_timer_funcs.cpp \
+      --replace-fail 'radio_co_logo, 124, 61, 4,' 'nullptr, 0, 0, 0,' \
+      --replace-fail 'live365_logo, 124, 61, 4,' 'nullptr, 0, 0, 0,'
   '';
 
   nativeBuildInputs = [ pkg-config ];
