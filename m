From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayland, wayland-scanner: drop mainProgram
Date: Thu, 03 Oct 2024 06:17:22 +0000
Message-ID: <346084.patch.feb2fb88f8ad@nixpkgs.nixlore.dev>
In-Reply-To: <346084@nixpkgs.nixlore.dev>
References: <346084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346084/commits/feb2fb88f8ada438e7360ee3a42066bd860fa1b3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these work after the wayland-scanner split:

    $ nix run nixpkgs#wayland
    error: unable to execute '/nix/store/cdnwvy5zyh6la8x1cal00xmvsj8x3dai-wayland-1.23.1/bin/wayland-scanner': No such file or directory
    $ nix run nixpkgs#wayland-scanner
    error: unable to execute '/nix/store/brvm2amwi0rqng04mjfavjcmd2g0ym4v-wayland-scanner-1.23.1/bin/wayland-scanner': No such file or directory
---
 pkgs/development/libraries/wayland/default.nix | 1 -
 pkgs/development/libraries/wayland/scanner.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index 72ba54250b51..36273ba3ba67 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Core Wayland window system code and protocol";
-    mainProgram = "wayland-scanner";
     longDescription = ''
       Wayland is a project to define a protocol for a compositor to talk to its
       clients as well as a library implementation of the protocol.
diff --git a/pkgs/development/libraries/wayland/scanner.nix b/pkgs/development/libraries/wayland/scanner.nix
index d826901d01e6..946b73468c57 100644
--- a/pkgs/development/libraries/wayland/scanner.nix
+++ b/pkgs/development/libraries/wayland/scanner.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation {
 
   meta = with lib; {
     inherit (wayland.meta) homepage license maintainers;
-    mainProgram = "wayland-scanner";
     description = "C code generator for Wayland protocol XML files";
     platforms = platforms.unix;
   };
