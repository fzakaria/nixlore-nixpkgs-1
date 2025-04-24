From: "Jonathan del Strother" <me@delstrother.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pngout: 20200115 -> 20230322
Date: Thu, 24 Apr 2025 12:18:03 +0000
Message-ID: <401426.patch.70365f06c6c7@nixpkgs.nixlore.dev>
In-Reply-To: <401426@nixpkgs.nixlore.dev>
References: <401426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401426/commits/70365f06c6c799019765af1071c9c02618b92878
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bumps the nix `version` of the package to 20230322, although the
linux binary remains unchanged. The 20230322 release just adds aarch64-darwin
support to the mac binary.

(cherry picked from commit a3a1c578ed462e7c7e7d959059a82d5fff2cccde)
---
 pkgs/by-name/pn/pngout/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pn/pngout/package.nix b/pkgs/by-name/pn/pngout/package.nix
index c8a59c29033a..ffe2f663501f 100644
--- a/pkgs/by-name/pn/pngout/package.nix
+++ b/pkgs/by-name/pn/pngout/package.nix
@@ -7,6 +7,9 @@
 
 let
   platforms = {
+    aarch64-darwin = {
+      folder = ".";
+    };
     aarch64-linux = {
       folder = "aarch64";
       ld-linux = "ld-linux-aarch64.so.1";
@@ -33,22 +36,22 @@ let
   download =
     if stdenv.hostPlatform.isDarwin then
       {
-        extension = "macos.zip";
-        hash = "sha256-MnL6lH7q/BrACG4fFJNfnvoh0JClVeaJIlX+XIj2aG4=";
+        suffix = "20230322-mac.zip";
+        hash = "sha256-Lj63k0UgYECuOg0NDs/prQHZL+UAK4oWdqZWMqVoQOE=";
       }
     else
       {
-        extension = "linux.tar.gz";
+        suffix = "20200115-linux.tar.gz";
         hash = "sha256-rDi7pvDeKQM96GZTjDr6ZDQTGbaVu+OI77xf2egw6Sg=";
       };
 in
 stdenv.mkDerivation rec {
   pname = "pngout";
-  version = "20200115";
+  version = "20230322";
 
   src = fetchurl {
     inherit (download) hash;
-    url = "http://static.jonof.id.au/dl/kenutils/pngout-${version}-${download.extension}";
+    url = "https://www.jonof.id.au/files/kenutils/pngout-${download.suffix}";
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ unzip ];
