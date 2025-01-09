From: "Sergio Scabuzzo" <sergio@ecotechie.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)
Date: Thu, 09 Jan 2025 23:47:21 +0000
Message-ID: <372511.patch.fa4a76acc747@nixpkgs.nixlore.dev>
In-Reply-To: <372511@nixpkgs.nixlore.dev>
References: <372511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372511/commits/fa4a76acc7474edb7e8e175281bb41d8c0961ccf
X-GitHub-Login: ecotechie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrade the version of Zoom on x86_64-linux due to OOM issues
---
 pkgs/by-name/zo/zoom-us/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 0b2581aaf458..7cc46715e99c 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -47,12 +47,12 @@ let
   throwSystem = throw "Unsupported system: ${system}";
 
   # Zoom versions are released at different times for each platform
-  # and often with different versions.  We write them on three lines
+  # and often with different versions. We write them on three lines
   # like this (rather than using {}) so that the updater script can
   # find where to edit them.
   versions.aarch64-darwin = "6.3.1.45300";
   versions.x86_64-darwin = "6.3.1.45300";
-  versions.x86_64-linux = "6.3.1.5673";
+  versions.x86_64-linux = "6.2.11.5069";
 
   srcs = {
     aarch64-darwin = fetchurl {
@@ -66,7 +66,7 @@ let
     };
     x86_64-linux = fetchurl {
       url = "https://zoom.us/client/${versions.x86_64-linux}/zoom_x86_64.pkg.tar.xz";
-      hash = "sha256-0gREcRnGkiFj6kIra0laR5PUqrb0Jvoj6gDfpAVLRtg=";
+      hash = "sha256-k8T/lmfgAFxW1nwEyh61lagrlHP5geT2tA7e5j61+qw=";
     };
   };
 
