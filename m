From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gearlever: 2.0.6 -> 2.0.7
Date: Mon, 09 Sep 2024 11:26:39 +0000
Message-ID: <340749.patch.173ffd626e51@nixpkgs.nixlore.dev>
In-Reply-To: <340749@nixpkgs.nixlore.dev>
References: <340749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340749/commits/173ffd626e5101fcce413a50d6a6f243c43577ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gearlever: add libnotify to wrapper PATH
---
 pkgs/by-name/ge/gearlever/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gearlever/package.nix b/pkgs/by-name/ge/gearlever/package.nix
index 238e803cc875..acaa80af9693 100644
--- a/pkgs/by-name/ge/gearlever/package.nix
+++ b/pkgs/by-name/ge/gearlever/package.nix
@@ -16,18 +16,19 @@
   appimage-run,
   gtk4,
   bintools,
+  libnotify,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "gearlever";
-  version = "2.0.6";
+  version = "2.0.7";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "mijorus";
     repo = "gearlever";
-    rev = version;
-    hash = "sha256-+JuF0SL+2yVgkKPItt9Vq6SLcnxaMSWxIeVhY9XLX28=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Zp0w6ZJFRV5IANF0sY/n8jqgG+3h9J2eV/dUP+we8PY=";
   };
 
   postPatch =
@@ -79,6 +80,7 @@ python3Packages.buildPythonApplication rec {
         desktop-file-utils # update-desktop-database
         gtk4.dev # gtk4-launch
         bintools # readelf
+        libnotify # notify-send
       ]
     }"
   ];
