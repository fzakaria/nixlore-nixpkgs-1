From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3: avoid pulling in fcitx5
Date: Thu, 24 Apr 2025 19:35:05 +0000
Message-ID: <401534.patch.01415dddcd6f@nixpkgs.nixlore.dev>
In-Reply-To: <401534@nixpkgs.nixlore.dev>
References: <401534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401534/commits/01415dddcd6f27a0db77f9211c0855bfd16b2609
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fcitx5 is not actually required to build all features of sdl3.
The sdl3 / fcitx5 integration works entirely via dbus [1].

This means any reverse dependency wanting to use sdl3 + fcitx5
needs to make sure fcitx5 is available itself.
Adding it to sdl3 is not the correct approach.

Different distros such as Fedora do not
pull fcitx5 as a direct dependency to sdl3 [2].

Further, fcitx5 pulls in a lot of Qt5 dependencies.
This breaks cross-compilation, Qt5 cross is very broken currently, see #314724.
It also unnecessarily increases closure size and hurts build parallelism.

[1] https://github.com/libsdl-org/SDL/blob/32bbabe2a51b52b243f3c2869ba6ef17f75024ee/CMakeLists.txt#L1690-L1696
[2] https://src.fedoraproject.org/rpms/SDL3/blob/rawhide/f/SDL3.spec
---
 pkgs/by-name/sd/sdl3/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 1093605f44c1..2253842c39ea 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -7,7 +7,6 @@
   cmake,
   darwinMinVersionHook,
   dbus,
-  fcitx5,
   fetchFromGitHub,
   ibus,
   installShellFiles,
@@ -100,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
       apple-sdk_11
     ]
     ++ lib.optionals ibusSupport [
-      fcitx5
       ibus
     ]
     ++ lib.optional waylandSupport zenity;
