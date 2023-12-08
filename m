From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/40] darwin."10.13.6".libdispatch: Drop private headers
Date: Fri, 08 Dec 2023 22:33:43 +0000
Message-ID: <273017.patch.48ed9c52e708@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/48ed9c52e708916d42268b99f3aa3326f65e882e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not part of the SDK so we shouldn't need them in general.

TODO: Evaluate whether CF still needs these and add a privateHeaders
      output.
---
 .../darwin/apple-source-releases/default.nix  |  4 +-
 .../libdispatch/10.13.6.nix                   | 39 +++++++++++++++++++
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..df256b3cc493 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -333,7 +333,9 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     "10.13.6" = let applePackageMapping = namePath: applePackage''
                       self."10.13.6" # Have packages depend on each other
                                      # rather than previous versions.
-                      { }."${namePath}" or namePath;
+                      { libdispatch = "libdispatch/10.13.6.nix";
+                      }."${namePath}"
+                      or namePath;
                  in import ./macos-10.13.6.nix
                       { applePackage' = applePackageMapping; };
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix
new file mode 100644
index 000000000000..7f09e19f4cf7
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libdispatch/10.13.6.nix
@@ -0,0 +1,39 @@
+{ appleDerivation', stdenvNoCC }:
+
+appleDerivation' stdenvNoCC {
+  dontConfigure = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p $out/include/dispatch $out/include/os
+
+    cp -r dispatch/*.h $out/include/dispatch
+    cp -r os/object*.h  $out/include/os
+
+    # gcc compatability. Source: https://stackoverflow.com/a/28014302/3714556
+    substituteInPlace $out/include/dispatch/object.h \
+      --replace-fail 'typedef void (^dispatch_block_t)(void);' \
+                     '#ifdef __clang__
+                      typedef void (^dispatch_block_t)(void);
+                      #else
+                      typedef void* dispatch_block_t;
+                      #endif'
+  '';
+
+  appleHeaders = ''
+    dispatch/base.h
+    dispatch/block.h
+    dispatch/data.h
+    dispatch/dispatch.h
+    dispatch/group.h
+    dispatch/introspection.h
+    dispatch/io.h
+    dispatch/object.h
+    dispatch/once.h
+    dispatch/queue.h
+    dispatch/semaphore.h
+    dispatch/source.h
+    dispatch/time.h
+    os/object.h
+    os/object_private.h
+  '';
+}
