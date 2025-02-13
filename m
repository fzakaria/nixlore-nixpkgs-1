From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] forecast: use libcosmicAppHook
Date: Thu, 13 Feb 2025 22:06:37 +0000
Message-ID: <381874.patch.d444960d1a98@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/d444960d1a98ea85bddeec6b21e241bdc2d43860
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forecast/package.nix | 39 ++++------------------------
 1 file changed, 5 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/fo/forecast/package.nix b/pkgs/by-name/fo/forecast/package.nix
index 9caca19cafdb..87ced2b58bba 100644
--- a/pkgs/by-name/fo/forecast/package.nix
+++ b/pkgs/by-name/fo/forecast/package.nix
@@ -5,22 +5,16 @@
   fetchFromGitHub,
 
   # nativeBuildInputs
-  autoPatchelfHook,
+  libcosmicAppHook,
   just,
-  pkg-config,
-  wrapGAppsHook3,
 
   # buildInputs
-  libxkbcommon,
   openssl,
-  vulkan-loader,
-  wayland,
-  nix-update-script,
 
-  cosmic-icons,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   pname = "forecast";
   version = "0-unstable-2024-09-23";
 
@@ -49,37 +43,14 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
-    autoPatchelfHook
+    libcosmicAppHook
     just
-    pkg-config
-    wrapGAppsHook3
   ];
 
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
-  buildInputs = [
-    libxkbcommon
-    openssl
-    vulkan-loader
-    wayland
-  ];
-
-  env = {
-    # COSMIC applications now uses vergen for the About page
-    VERGEN_GIT_COMMIT_DATE = "1970-01-01";
-    VERGEN_GIT_SHA = src.rev;
-  };
-
-  runtimeDependencies = [
-    libxkbcommon
-    wayland
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/cosmic-ext-forecast \
-      --suffix XDG_DATA_DIRS : "${cosmic-icons}/share"
-  '';
+  buildInputs = [ openssl ];
 
   justFlags = [
     "--set"
