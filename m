From: "LoC" <loc@locrealloc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulationstation-de: fix opengl not found (#402912)
Date: Wed, 30 Apr 2025 11:30:17 +0000
Message-ID: <403026.patch.f7d573e6ce44@nixpkgs.nixlore.dev>
In-Reply-To: <403026@nixpkgs.nixlore.dev>
References: <403026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403026/commits/f7d573e6ce44e78ce164777b4328427e3577588c
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: LoC <loc@locrealloc.de>
---
 pkgs/by-name/em/emulationstation-de/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
index 999909d689ad..7646b0754512 100644
--- a/pkgs/by-name/em/emulationstation-de/package.nix
+++ b/pkgs/by-name/em/emulationstation-de/package.nix
@@ -17,6 +17,7 @@
   poppler,
   pugixml,
   SDL2,
+  libGL,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     poppler
     pugixml
     SDL2
+    libGL
   ];
 
   cmakeFlags = [ (lib.cmakeBool "APPLICATION_UPDATER" false) ];
