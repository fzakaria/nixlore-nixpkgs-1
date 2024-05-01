From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Wed, 01 May 2024 07:13:32 +0000
Message-ID: <307833.rc1585963101@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.2a6e74ce5c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1585963101
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -3,15 +3,20 @@
> [...]
> +  xcodebuild,
>  }:
>  
> -stdenv.mkDerivation rec {
> +let
> +  stdenv' = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +in
> +stdenv'.mkDerivation rec {

Nixpkgs seems to move away from using `rec` towards `finalAttrs`.
☝️ If this suggestion is accepted, please ensure that the opening parenthesis before `finalAttrs` is closed at the end of the file (for some odd reason I cannot make that suggestion here currently…)
```suggestion
stdenv'.mkDerivation (finalAttrs: {
```
