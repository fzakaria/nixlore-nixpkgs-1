From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update: rio
Date: Thu, 30 Nov 2023 15:53:17 +0000
Message-ID: <271218.patch.b3df636af591@nixpkgs.nixlore.dev>
In-Reply-To: <271218@nixpkgs.nixlore.dev>
References: <271218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271218/commits/b3df636af5911ded79c39b68f532085797d014a5
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/rio/default.nix        | 41 ++++++++++---------
 1 file changed, 21 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index 6ebd8f6f521d..2088024e61e1 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -28,34 +28,35 @@
 , wayland
 }:
 let
-  rlinkLibs = if stdenv.isDarwin then [
-    darwin.libobjc
-    darwin.apple_sdk_11_0.frameworks.AppKit
-  ] else [
-    (lib.getLib gcc-unwrapped)
-    fontconfig
-    libGL
-    libxkbcommon
-    vulkan-loader
-  ] ++ lib.optionals withX11 [
-    libX11
-    libXcursor
-    libXi
-    libXrandr
-    libxcb
-  ] ++ lib.optionals withWayland [
-    wayland
-  ];
+  rlinkLibs =
+    if stdenv.isDarwin then [
+      darwin.libobjc
+      darwin.apple_sdk_11_0.frameworks.AppKit
+    ] else [
+      (lib.getLib gcc-unwrapped)
+      fontconfig
+      libGL
+      libxkbcommon
+      vulkan-loader
+    ] ++ lib.optionals withX11 [
+      libX11
+      libXcursor
+      libXi
+      libXrandr
+      libxcb
+    ] ++ lib.optionals withWayland [
+      wayland
+    ];
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
-  version = "0.0.27";
+  version = "0.0.28";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     rev = "v${version}";
-    hash = "sha256-q3Wq7jIYE4g1uPAlpzNWvwUvMy9eN6NQNmPNC4cFmYg=";
+    hash = "p7omKkop1pYGP9ries0TwhRjPdndfnHq7GvnSZq1U4k=";
   };
 
   cargoHash = "sha256-SP85se+H4jL/cXyvfbFS2lxpNSjuptAIPs3/htcrMcw=";
