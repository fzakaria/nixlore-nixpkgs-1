From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <muscaln@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkmark: 2017.08-unstable-2023-04-12 -> 2025.01
Date: Sun, 16 Mar 2025 08:39:50 +0000
Message-ID: <390326.patch.407cc593013a@nixpkgs.nixlore.dev>
In-Reply-To: <390326@nixpkgs.nixlore.dev>
References: <390326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390326/commits/407cc593013a5bf1836eb4f2d713013446d6d6b5
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkmark/package.nix | 27 ++++++++++++++++-----------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/vk/vkmark/package.nix b/pkgs/by-name/vk/vkmark/package.nix
index 5bc45e153067..62c1101460f9 100644
--- a/pkgs/by-name/vk/vkmark/package.nix
+++ b/pkgs/by-name/vk/vkmark/package.nix
@@ -14,20 +14,25 @@
   assimp,
   libxcb,
   xcbutilwm,
-  unstableGitUpdater,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "vkmark";
-  version = "2017.08-unstable-2023-04-12";
+  version = "2025.01";
 
   src = fetchFromGitHub {
     owner = "vkmark";
     repo = "vkmark";
-    rev = "ab6e6f34077722d5ae33f6bd40b18ef9c0e99a15";
-    sha256 = "sha256-X1Y2U1aJymKrv3crJLN7tvXHG2W+w0W5gB2g00y4yvc=";
+    rev = finalAttrs.version;
+    sha256 = "sha256-Rjpjqe7htwlhDdwELm74MvSzHzXLhRD/P8IES7nz/VY=";
   };
 
+  postPatch = ''
+    substituteInPlace src/meson.build \
+      --replace-fail "vulkan_dep.get_pkgconfig_variable('prefix')" "'${vulkan-headers}'"
+  '';
+
   nativeBuildInputs = [
     meson
     ninja
@@ -45,14 +50,14 @@ stdenv.mkDerivation {
     wayland-protocols
   ];
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Extensible Vulkan benchmarking suite";
     homepage = "https://github.com/vkmark/vkmark";
-    license = with licenses; [ lgpl21Plus ];
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ muscaln ];
+    license = with lib.licenses; [ lgpl21Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ muscaln ];
     mainProgram = "vkmark";
   };
-}
+})
