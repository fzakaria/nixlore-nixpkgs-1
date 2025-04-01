From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager: remove unused libsoup_2_4 dependency
Date: Tue, 01 Apr 2025 21:53:35 +0000
Message-ID: <395311.patch.3609928eec58@nixpkgs.nixlore.dev>
In-Reply-To: <395311@nixpkgs.nixlore.dev>
References: <395311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395311/commits/3609928eec5894d5a483a14f81346f53480619f9
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsoup dependency was replaced by curl upstream in the 1.8 release [1].
In adec41e57363cc179dae17921e7ee89c2efb4660 [2] the nix package was updated.
However, the libsoup dependency was never dropped and is now unused.
This does the drop, after 8 years of it not being used.

[1] https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/blob/40ddff9cc9f8957ad5c66907c77640f7fccca9ab/NEWS#L1245
[2] https://github.com/NixOS/nixpkgs/commit/adec41e57363cc179dae17921e7ee89c2efb4660
---
 pkgs/tools/networking/networkmanager/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index 926fe07da660..93414bacae42 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -28,7 +28,6 @@
   openresolv,
   libndp,
   newt,
-  libsoup_2_4,
   ethtool,
   gnused,
   iputils,
@@ -160,7 +159,6 @@ stdenv.mkDerivation (finalAttrs: {
     modemmanager
     readline
     newt
-    libsoup_2_4
     jansson
     dbus # used to get directory paths with pkg-config during configuration
   ];
