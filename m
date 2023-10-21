From: "netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ideviceinstaller: fix build
Date: Sat, 21 Oct 2023 22:21:23 +0000
Message-ID: <262621.patch.261caf29f49d@nixpkgs.nixlore.dev>
In-Reply-To: <262621@nixpkgs.nixlore.dev>
References: <262621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262621/commits/261caf29f49d0c14d6896639be3b033aa305e977
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package ideviceinstaller fails to build, because it uses the
deprecated function zip_get_num_entries. This commit allows the usage of
deprecated functions to fix the build.
---
 pkgs/tools/misc/ideviceinstaller/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/ideviceinstaller/default.nix b/pkgs/tools/misc/ideviceinstaller/default.nix
index c140b9ba1a81..84f1d440c586 100644
--- a/pkgs/tools/misc/ideviceinstaller/default.nix
+++ b/pkgs/tools/misc/ideviceinstaller/default.nix
@@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
     libzip
   ];
 
+  # the package uses zip_get_num_entries, which is deprecated
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error=deprecated-declarations"
+  ];
+
   preAutoreconf = ''
     export RELEASE_VERSION=${version}
   '';
