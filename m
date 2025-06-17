From: "wxlyyy" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeefPlugins.lyricbar & deadbeefPlugins.musical-spectrum: fix build
Date: Tue, 17 Jun 2025 10:12:43 +0000
Message-ID: <417494.patch.02ba3527de94@nixpkgs.nixlore.dev>
In-Reply-To: <417494@nixpkgs.nixlore.dev>
References: <417494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417494/commits/02ba3527de94784dd319bdf1149922c122d2002c
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/plugins/lyricbar.nix         | 2 ++
 pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
index 3a6a705de5cb..28b390d837e9 100644
--- a/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/lyricbar.nix
@@ -26,6 +26,8 @@ stdenv.mkDerivation {
     libxmlxx3
   ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
   buildFlags = [ "gtk3" ];
 
   meta = with lib; {
diff --git a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
index f0a77e38e41d..3cac7e91ec29 100644
--- a/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/musical-spectrum.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation {
   ];
   makeFlags = [ "gtk3" ];
 
+  NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
   installPhase = ''
     runHook preInstall
 
