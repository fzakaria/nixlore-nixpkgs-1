From: "Funkeleinhorn" <git@funkeleinhorn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaylock-effects: fix pkg-config of wayland-scanner
Date: Mon, 02 Sep 2024 07:57:04 +0000
Message-ID: <338960.patch.2e468e430d79@nixpkgs.nixlore.dev>
In-Reply-To: <338960@nixpkgs.nixlore.dev>
References: <338960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338960/commits/2e468e430d7946172a861625b0f4d81b1466af1c
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split out of wayland-scanner from wayland into its own package:
https://github.com/NixOS/nixpkgs/commit/921bd99f8de553bd45be0ed298619589f2b7fee4
caused issues with pkg-config not finding wayland-scanner anymore.
This commit fixes this by adding pkg-config to depsBuildBuild as done
for other packages having the same issues like:
https://github.com/NixOS/nixpkgs/commit/ff498279120074a4d9fdbbb7d18f7cebe57a7c9a
---
 pkgs/by-name/sw/swaylock-effects/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sw/swaylock-effects/package.nix b/pkgs/by-name/sw/swaylock-effects/package.nix
index c5dbf3766f06..aa35229e6efd 100644
--- a/pkgs/by-name/sw/swaylock-effects/package.nix
+++ b/pkgs/by-name/sw/swaylock-effects/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
   '';
 
   strictDeps = true;
+  depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner];
   buildInputs = [ wayland wayland-protocols libxkbcommon cairo gdk-pixbuf pam ];
 
