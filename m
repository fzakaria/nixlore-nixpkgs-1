From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluffychat: fix OpenGL dependency
Date: Mon, 07 Jul 2025 02:20:16 +0000
Message-ID: <423076.patch.6564a1f26b17@nixpkgs.nixlore.dev>
In-Reply-To: <423076@nixpkgs.nixlore.dev>
References: <423076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423076/commits/6564a1f26b17a465ecf7784a37b8b18c92aa2343
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add mesa, and libglvnd, to LD_LIBRARY_PATH via extraWrapProgramArgs to ensure
the Flutter application can initialize OpenGL.

Without OpenGL libs it started GUI but it shows this message only:
> No available configurations for given pixel format
---
 pkgs/by-name/fl/fluffychat/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/fl/fluffychat/package.nix b/pkgs/by-name/fl/fluffychat/package.nix
index f0b293728bd8..cbe579400879 100644
--- a/pkgs/by-name/fl/fluffychat/package.nix
+++ b/pkgs/by-name/fl/fluffychat/package.nix
@@ -4,6 +4,8 @@
   imagemagick,
   libgbm,
   libdrm,
+  mesa,
+  libglvnd,
   flutter332,
   pulseaudio,
   copyDesktopItems,
@@ -44,6 +46,16 @@ flutter332.buildFlutterApplication (
 
     inherit targetFlutterPlatform;
 
+    # Provide OpenGL for the Flutter application.
+    extraWrapProgramArgs = ''
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          mesa
+          libglvnd
+        ]
+      }
+    '';
+
     meta =
       {
         description = "Chat with your friends (matrix client)";
