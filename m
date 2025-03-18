From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] netbird: remove `darwin` parameter
Date: Tue, 18 Mar 2025 15:17:18 +0000
Message-ID: <390989.patch.6a6ac547f66d@nixpkgs.nixlore.dev>
In-Reply-To: <390989@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989/commits/6a6ac547f66dcae0fda66325ff9ea4a6ea9b8a41
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 0936cf902b67..a6f8053174e0 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -12,7 +12,6 @@
   libX11,
   libXcursor,
   libXxf86vm,
-  darwin,
   ui ? false,
   netbird-ui,
   versionCheckHook,
@@ -45,21 +44,13 @@ buildGoModule (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ] ++ lib.optional ui pkg-config;
 
-  buildInputs =
-    lib.optionals (stdenv.hostPlatform.isLinux && ui) [
-      gtk3
-      libayatana-appindicator
-      libX11
-      libXcursor
-      libXxf86vm
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin && ui) [
-      darwin.apple_sdk.frameworks.Cocoa
-      darwin.apple_sdk.frameworks.IOKit
-      darwin.apple_sdk.frameworks.Kernel
-      darwin.apple_sdk.frameworks.UserNotifications
-      darwin.apple_sdk.frameworks.WebKit
-    ];
+  buildInputs = lib.optionals (stdenv.hostPlatform.isLinux && ui) [
+    gtk3
+    libayatana-appindicator
+    libX11
+    libXcursor
+    libXxf86vm
+  ];
 
   subPackages = lib.attrNames modules;
 
