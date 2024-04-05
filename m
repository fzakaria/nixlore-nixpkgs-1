From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guitarix: 0.44.1 -> 0.46.0
Date: Fri, 05 Apr 2024 17:05:11 +0000
Message-ID: <300108.rc1554012126@nixpkgs.nixlore.dev>
In-Reply-To: <300108.patch.f0fde0f8ce01@nixpkgs.nixlore.dev>
References: <300108@nixpkgs.nixlore.dev> <300108.patch.f0fde0f8ce01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300108#discussion_r1554012126
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/guitarix/default.nix b/pkgs/applications/audio/guitarix/default.nix
> @@ -42,30 +41,15 @@ let
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "guitarix";
> -  version = "0.44.1";
> +  version = "0.46.0";
>  
>    src = fetchurl {

Use `fetchFromGitHub` instead. This will still fetch a tarball / zip of the desired repo tag, but is easier to read and can be updated automatically when a new release tag is pushed.

Edit: Just now read the "Please use the attached guitarix2-0.46.0.tar.xz package to build, as the other files provided by github missing the needed submodules." in the release notes, which I find somewhat curious. You can add `fetchSubmodules = true;` to the `fetchFromGitHub` call instead.
