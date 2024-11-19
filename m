From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waypipe: 0.9.1 -> 0.9.2
Date: Tue, 19 Nov 2024 06:58:37 +0000
Message-ID: <357168.patch.21dea5914a26@nixpkgs.nixlore.dev>
In-Reply-To: <357168@nixpkgs.nixlore.dev>
References: <357168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357168/commits/21dea5914a26d212c263da3620db79e47dd4646b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/mstoeckl/waypipe/-/releases/v0.9.2
---
 pkgs/by-name/wa/waypipe/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/waypipe/package.nix b/pkgs/by-name/wa/waypipe/package.nix
index 122f3f6bdf1b..cef986ddae01 100644
--- a/pkgs/by-name/wa/waypipe/package.nix
+++ b/pkgs/by-name/wa/waypipe/package.nix
@@ -1,26 +1,29 @@
 { lib, stdenv, fetchFromGitLab
 , meson, ninja, pkg-config, scdoc
 , mesa, lz4, zstd, ffmpeg, libva
+, wayland, wayland-scanner
 }:
 
 stdenv.mkDerivation rec {
   pname = "waypipe";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mstoeckl";
     repo = "waypipe";
     rev = "v${version}";
-    hash = "sha256-4I8ohllhIA3/LNgFAKH5GwwHKO5QKNex0+Be0OOgR14=";
+    hash = "sha256-DW+WWwuav0lxnoV55L8RrX0enRURRnHMljtwEC0+9t4=";
   };
 
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ meson ninja pkg-config scdoc ];
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
   buildInputs = [
     # Optional dependencies:
     mesa lz4 zstd ffmpeg libva
+
+    wayland
   ];
 
   meta = with lib; {
