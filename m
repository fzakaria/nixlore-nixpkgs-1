From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] freedv: remove sioclient dependency
Date: Fri, 06 Jun 2025 09:54:13 +0000
Message-ID: <414478.patch.185cbed8eb12@nixpkgs.nixlore.dev>
In-Reply-To: <414478@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478/commits/185cbed8eb120ae66c458f3c4991609cd2e0a4ad
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to prepare for the removal of sioclient, which doesn't build
with newer asio. Freedv no longer depends on sioclient after 2.0.0,
which got removed in https://github.com/drowe67/freedv-gui/pull/836
---
 pkgs/by-name/fr/freedv/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index b558288d28d7..c8cb2fb3ed8c 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -18,7 +18,6 @@
   speexdsp,
   hamlib_4,
   wxGTK32,
-  sioclient,
   dbus,
   apple-sdk_15,
   nix-update-script,
@@ -115,7 +114,6 @@ stdenv.mkDerivation (finalAttrs: {
     speexdsp
     hamlib_4
     wxGTK32
-    sioclient
     python3.pkgs.numpy
   ]
   ++ (
