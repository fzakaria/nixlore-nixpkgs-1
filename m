From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] umr: use nix-update-script
Date: Tue, 16 Jan 2024 15:44:06 +0000
Message-ID: <281348.patch.f5d30774ec9d@nixpkgs.nixlore.dev>
In-Reply-To: <281348@nixpkgs.nixlore.dev>
References: <281348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281348/commits/f5d30774ec9d24f74a979573333cb281a108db34
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/umr/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/misc/umr/default.nix b/pkgs/development/misc/umr/default.nix
index 59cf67e60de0..37177f926b68 100644
--- a/pkgs/development/misc/umr/default.nix
+++ b/pkgs/development/misc/umr/default.nix
@@ -14,6 +14,8 @@
 , ncurses
 , SDL2
 , bash-completion
+
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -50,6 +52,8 @@ stdenv.mkDerivation rec {
     rm -r $out/lib
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A userspace debugging and diagnostic tool for AMD GPUs";
     homepage = "https://gitlab.freedesktop.org/tomstdenis/umr";
