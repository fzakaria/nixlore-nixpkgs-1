From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/22] dwm: move `nixpkgs.config` logic inside the recipe
Date: Sat, 12 Jul 2025 16:27:05 +0000
Message-ID: <424634.patch.df0a8d38ec8a@nixpkgs.nixlore.dev>
In-Reply-To: <424634@nixpkgs.nixlore.dev>
References: <424634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424634/commits/df0a8d38ec8a8e657b86f7e289b2eb591dcab315
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added support for `conf` and `extraLibs`
---
 pkgs/applications/window-managers/dwm/default.nix | 9 ++++++---
 pkgs/top-level/all-packages.nix                   | 6 +-----
 2 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/window-managers/dwm/default.nix b/pkgs/applications/window-managers/dwm/default.nix
index efb5f34363ce..62fb5a5e1043 100644
--- a/pkgs/applications/window-managers/dwm/default.nix
+++ b/pkgs/applications/window-managers/dwm/default.nix
@@ -7,8 +7,11 @@
   libXft,
   writeText,
   pkg-config,
-  patches ? [ ],
-  conf ? null,
+  # customization
+  config,
+  conf ? config.dwm.conf or null,
+  patches ? config.dwm.patches or [ ],
+  extraLibs ? config.dwm.extraLibs or [ ],
   # update script dependencies
   gitUpdater,
 }:
@@ -28,7 +31,7 @@ stdenv.mkDerivation rec {
     libX11
     libXinerama
     libXft
-  ];
+  ] ++ extraLibs;
 
   prePatch = ''
     sed -i "s@/usr/local@$out@" config.mk
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01664628ec11..ba9311b383ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12042,11 +12042,7 @@ with pkgs;
     wlroots = wlroots_0_18;
   };
 
-  dwm = callPackage ../applications/window-managers/dwm {
-    # dwm is configured entirely through source modification. Allow users to
-    # specify patches through nixpkgs.config.dwm.patches
-    patches = config.dwm.patches or [ ];
-  };
+  dwm = callPackage ../applications/window-managers/dwm { };
 
   evilwm = callPackage ../applications/window-managers/evilwm {
     patches = config.evilwm.patches or [ ];
