From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snander: init at 1.7.8
Date: Sun, 27 Apr 2025 03:37:45 +0000
Message-ID: <401003.rc2061987895@nixpkgs.nixlore.dev>
In-Reply-To: <401003.rc2056384438@nixpkgs.nixlore.dev>
References: <401003@nixpkgs.nixlore.dev> <401003.rc2056384438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401003#discussion_r2061987895
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snander/package.nix b/pkgs/by-name/sn/snander/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  libusb1,
> +}:
> +
> +stdenv.mkDerivation rec {

like @illdefined said if you want to access derivation attributes you should use finalAttrs, like this
```
stdenv.mkDerivation (finalAttrs: {
  pname = "snander";
  version = "1.7.8";

  src = fetchFromGitHub {
    owner = "Droid-Max";
    repo = "SNANDer";
    tag = "v.${finalAttrs.version}";
```
