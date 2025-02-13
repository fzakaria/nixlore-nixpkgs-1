From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] oboete: use `libcosmicAppHook`
Date: Thu, 13 Feb 2025 22:06:47 +0000
Message-ID: <381874.patch.c081e2b8941e@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/c081e2b8941ed58fe8b8c70b32a9a1ca9ac5a276
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/oboete/package.nix | 28 +++-------------------------
 1 file changed, 3 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ob/oboete/package.nix b/pkgs/by-name/ob/oboete/package.nix
index 037d72024ce5..779ff37241e1 100644
--- a/pkgs/by-name/ob/oboete/package.nix
+++ b/pkgs/by-name/ob/oboete/package.nix
@@ -2,12 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook3,
-  libxkbcommon,
+  libcosmicAppHook,
   sqlite,
-  vulkan-loader,
-  wayland,
   nix-update-script,
 }:
 
@@ -25,27 +21,9 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-91JMgdpMXL0a7oZXAG5xgiulOIyVXQ5x09wN3XDeSy0=";
 
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-  ];
+  nativeBuildInputs = [ libcosmicAppHook ];
 
-  buildInputs = [
-    libxkbcommon
-    sqlite
-    vulkan-loader
-    wayland
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/oboete \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          libxkbcommon
-          wayland
-        ]
-      }"
-  '';
+  buildInputs = [ sqlite ];
 
   passthru = {
     updateScript = nix-update-script { };
