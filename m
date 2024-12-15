From: "zvolin" <mac.zwolinski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium: fix read out of range on aarch64 16k pages builds
Date: Sun, 15 Dec 2024 13:07:16 +0000
Message-ID: <365364.patch.608b73b8be01@nixpkgs.nixlore.dev>
In-Reply-To: <365364@nixpkgs.nixlore.dev>
References: <365364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365364/commits/608b73b8be01613fcf4fb817204c7be1caef77b2
X-GitHub-Login: zvolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: networkException <github@nwex.de>
---
 .../networking/browsers/chromium/common.nix      | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 0c990c1b9d2a..2d219cc12e9e 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -522,6 +522,22 @@ let
           excludes = [ "base/allocator/partition_allocator/src/partition_alloc/*" ];
           revert = true;
         })
+      ]
+      ++ lib.optionals (chromiumVersionAtLeast "131" && stdenv.hostPlatform.isAarch64) [
+        # Reverts decommit pooled pages which causes random crashes of tabs on systems
+        # with page sizes different than 4k. It 'supports' runtime page sizes, but has
+        # a hardcode for aarch64 systems.
+        # https://issues.chromium.org/issues/378017037
+        (fetchpatch {
+          name = "reverted-v8-decommit-pooled-paged-by-default.patch";
+          # https://chromium-review.googlesource.com/c/v8/v8/+/5864909
+          url = "https://chromium.googlesource.com/v8/v8/+/1ab1a14ad97394d384d8dc6de51bb229625e66d6^!?format=TEXT";
+          decode = "base64 -d";
+          stripLen = 1;
+          extraPrefix = "v8/";
+          revert = true;
+          hash = "sha256-PuinMLhJ2W4KPXI5K0ujw85ENTB1wG7Hv785SZ55xnY=";
+        })
       ];
 
     postPatch =
