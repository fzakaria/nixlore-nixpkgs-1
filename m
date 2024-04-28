From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: update to glfw 3.4
Date: Sun, 28 Apr 2024 22:41:50 +0000
Message-ID: <306264.rc1582426852@nixpkgs.nixlore.dev>
In-Reply-To: <306264.rc1581748652@nixpkgs.nixlore.dev>
References: <306264@nixpkgs.nixlore.dev> <306264.rc1581748652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306264#discussion_r1582426852
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix b/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix
> @@ -1,64 +1,8 @@
> -{ stdenv, lib, fetchFromGitHub, fetchpatch2, cmake, extra-cmake-modules
> -, libGL, wayland, wayland-protocols, libxkbcommon, libdecor
> -}:
> -
> -stdenv.mkDerivation {
> -  version = "unstable-2023-06-01";
> +{ glfw }:
> +glfw.overrideAttrs (old: {

> What you could do instead is have some kind of `common.nix` that you can import and use in both derivations.

So do you imply that we should to keep glfw-wayland-minecraft in parallel with the original glfw, rather than making it a package option?
