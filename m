From: "V" <v@anomalous.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] libfprint-tod_1_90: init at 1.90.7+git20210222+tod1
Date: Thu, 28 Mar 2024 01:39:55 +0000
Message-ID: <299624.patch.583842ee2e3c@nixpkgs.nixlore.dev>
In-Reply-To: <299624@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624/commits/583842ee2e3cd935cf95d76945853b243094e73a
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: Ia1c80ed2c8b51175e40df949bf61f7a9fa1aff30
---
 pkgs/top-level/all-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 889d9b3cd0cf..4c2d3103f578 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22252,6 +22252,22 @@ with pkgs;
 
   libfprint-tod = callPackage ../development/libraries/libfprint-tod { };
 
+  libfprint-tod_1_90 = libfprint-tod.overrideAttrs (_: rec {
+    version = "1.90.7+git20210222+tod1";
+    src = fetchFromGitLab {
+      domain = "gitlab.freedesktop.org";
+      owner = "3v1n0";
+      repo = "libfprint";
+      rev = "v${version}";
+      hash = "sha256-kli49SDVprDcRcHetsYTAeC5IpyXWYy/h+ymdIqPRzI=";
+    };
+    # udev_hwdb_dir is renamed to udev_rules_dir in the latest version, so this has to be set manually
+    mesonFlags = [
+      "-Ddrivers=all"
+      "-Dudev_hwdb_dir=${placeholder "out"}/lib/udev/hwdb.d"
+    ];
+  });
+
   libfprint-2-tod1-goodix = callPackage ../development/libraries/libfprint-2-tod1-goodix { };
 
   libfprint-2-tod1-goodix-550a = callPackage ../development/libraries/libfprint-2-tod1-goodix-550a { };
