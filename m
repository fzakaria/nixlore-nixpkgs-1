From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: do not set snapshot toolchain for native builds
Date: Mon, 30 Oct 2023 10:00:50 +0000
Message-ID: <264326.patch.216eb7c11cf0@nixpkgs.nixlore.dev>
In-Reply-To: <264326@nixpkgs.nixlore.dev>
References: <264326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264326/commits/216eb7c11cf096a7c3488151d0fcfcc39a8d0a4c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/229265#discussion_r1375338759
---
 pkgs/applications/networking/browsers/chromium/common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 2a686f87d164..022b5fa1c1dc 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -370,7 +370,10 @@ let
       # https://github.com/chromium/chromium/blob/d36462cc9279464395aea5e65d0893d76444a296/build/config/BUILDCONFIG.gn#L17-L44
       custom_toolchain = "//build/toolchain/linux/unbundle:default";
       host_toolchain = "//build/toolchain/linux/unbundle:host";
+    } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {
+      # setting this for native builds appears to increase the build time
       v8_snapshot_toolchain = "//build/toolchain/linux/unbundle:host";
+    } // {
 
       host_pkg_config = "${pkgsBuildBuild.pkg-config}/bin/pkg-config";
       pkg_config      = "${pkgsBuildHost.pkg-config}/bin/${stdenv.cc.targetPrefix}pkg-config";
