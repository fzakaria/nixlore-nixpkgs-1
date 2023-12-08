From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/40] darwin."10.13.6".libplatform: Drop headers
Date: Fri, 08 Dec 2023 22:33:37 +0000
Message-ID: <273017.patch.bacbca4b9a7b@nixpkgs.nixlore.dev>
In-Reply-To: <273017@nixpkgs.nixlore.dev>
References: <273017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273017/commits/bacbca4b9a7b21e4472b4bcf255c0556150dfd75
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The missing headers aren't in the SDK either.
---
 .../darwin/apple-source-releases/default.nix  |  4 +++-
 .../libplatform/10.13.6.nix                   | 20 +++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix

diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 4c233b2c5f69..935e0919c82c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -333,7 +333,9 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     "10.13.6" = let applePackageMapping = namePath: applePackage''
                       self."10.13.6" # Have packages depend on each other
                                      # rather than previous versions.
-                      { }."${namePath}" or namePath;
+                      { libplatform = "libplatform/10.13.6.nix";
+                      }."${namePath}"
+                      or namePath;
                  in import ./macos-10.13.6.nix
                       { applePackage' = applePackageMapping; };
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix
new file mode 100644
index 000000000000..35e0d9e8fc38
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libplatform/10.13.6.nix
@@ -0,0 +1,20 @@
+{ appleDerivation', stdenvNoCC }:
+
+appleDerivation' stdenvNoCC {
+  installPhase = ''
+    mkdir $out
+    cp -r include $out/include
+  '';
+
+  appleHeaders = ''
+    libkern/OSAtomic.h
+    libkern/OSAtomicDeprecated.h
+    libkern/OSAtomicQueue.h
+    libkern/OSCacheControl.h
+    libkern/OSSpinLockDeprecated.h
+    os/base.h
+    os/lock.h
+    setjmp.h
+    ucontext.h
+  '';
+}
