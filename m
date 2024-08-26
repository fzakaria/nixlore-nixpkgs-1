From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-applets: remove env substituteInPlace
Date: Mon, 26 Aug 2024 11:41:00 +0000
Message-ID: <337450.patch.c08b5fe4c34b@nixpkgs.nixlore.dev>
In-Reply-To: <337450@nixpkgs.nixlore.dev>
References: <337450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337450/commits/c08b5fe4c34bc05a6b438eed53b7b10562d12462
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-applets/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-applets/package.nix b/pkgs/by-name/co/cosmic-applets/package.nix
index c54d1b7b3b91..809010c31e8c 100644
--- a/pkgs/by-name/co/cosmic-applets/package.nix
+++ b/pkgs/by-name/co/cosmic-applets/package.nix
@@ -48,10 +48,6 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  postPatch = ''
-    substituteInPlace justfile --replace '#!/usr/bin/env' "#!$(command -v env)"
-  '';
-
   nativeBuildInputs = [ just pkg-config util-linuxMinimal ];
   buildInputs = [ dbus glib libinput libxkbcommon pulseaudio wayland udev ];
 
