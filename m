From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cardboard: add attributes
Date: Thu, 26 Oct 2023 00:56:26 +0000
Message-ID: <263481.patch.a4fdc03ee964@nixpkgs.nixlore.dev>
In-Reply-To: <263481@nixpkgs.nixlore.dev>
References: <263481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263481/commits/a4fdc03ee964f934ef96779f64b578a67cac5ecd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- split outputs
- passthru.providedSessions
- meta.mainProgram
---
 pkgs/by-name/ca/cardboard/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cardboard/package.nix b/pkgs/by-name/ca/cardboard/package.nix
index 2afb89ad6216..4bed07f0bc57 100644
--- a/pkgs/by-name/ca/cardboard/package.nix
+++ b/pkgs/by-name/ca/cardboard/package.nix
@@ -71,6 +71,8 @@ stdenv.mkDerivation {
 
   src = allSources.cardboard;
 
+  outputs = [ "out" "dev" "lib" "man" ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -117,13 +119,18 @@ stdenv.mkDerivation {
     (lib.mesonEnable "wlroots:libseat" false)
   ];
 
- # gcc12
+  # gcc12
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error=array-bounds" ];
 
+  passthru = {
+    providedSessions = [ "cardboard" ];
+  };
+
   meta = {
     homepage = "https://gitlab.com/cardboardwm/cardboard";
     description = "A scrollable, tiling Wayland compositor inspired on PaperWM";
     license = lib.licenses.gpl3Only;
+    mainProgram = "cardboard";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     inherit (wayland.meta) platforms;
   };
