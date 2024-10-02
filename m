From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3{11,12}Packages.imageio: format
Date: Wed, 02 Oct 2024 13:23:29 +0000
Message-ID: <345927.patch.5a9e0e3c299e@nixpkgs.nixlore.dev>
In-Reply-To: <345927@nixpkgs.nixlore.dev>
References: <345927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345927/commits/5a9e0e3c299ecad569eaf1bdcede3addfb83426f
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 5ff5ea3bfb10459c4b5bd540da51be981b8cf966
---
 .../python-modules/imageio/default.nix        | 30 ++++++++++---------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/imageio/default.nix b/pkgs/development/python-modules/imageio/default.nix
index 903b6f84e4c0..5e2ab8366ef3 100644
--- a/pkgs/development/python-modules/imageio/default.nix
+++ b/pkgs/development/python-modules/imageio/default.nix
@@ -45,20 +45,22 @@ buildPythonPackage rec {
     hash = "sha256-WeoZE2TPBAhzBBcZNQqoiqvribMCLSZWk/XpdMydvCQ=";
   };
 
-  patches = [
-    # Fix tests failing with new enough ffmpeg
-    # Upstream PR: https://github.com/imageio/imageio/pull/1101
-    # FIXME: remove when merged
-    (fetchpatch {
-      url = "https://github.com/imageio/imageio/commit/8d1bea4b560f3aa10ed2d250e483173f488f50fe.patch";
-      hash = "sha256-68CzSoJzbr21N97gWu5qVYh6QeBS9zon8XmytcVK89c=";
-    })
-  ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    (substituteAll {
-      src = ./libgl-path.patch;
-      libgl = "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
-    })
-  ];
+  patches =
+    [
+      # Fix tests failing with new enough ffmpeg
+      # Upstream PR: https://github.com/imageio/imageio/pull/1101
+      # FIXME: remove when merged
+      (fetchpatch {
+        url = "https://github.com/imageio/imageio/commit/8d1bea4b560f3aa10ed2d250e483173f488f50fe.patch";
+        hash = "sha256-68CzSoJzbr21N97gWu5qVYh6QeBS9zon8XmytcVK89c=";
+      })
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      (substituteAll {
+        src = ./libgl-path.patch;
+        libgl = "${libGL.out}/lib/libGL${stdenv.hostPlatform.extensions.sharedLibrary}";
+      })
+    ];
 
   build-system = [ setuptools ];
 
