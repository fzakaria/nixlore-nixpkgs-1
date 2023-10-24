From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/bitcraze: init, cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 13:16:54 +0000
Message-ID: <263132.rc1370140466@nixpkgs.nixlore.dev>
In-Reply-To: <263132.patch.7a763538afa1@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev> <263132.patch.7a763538afa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132#discussion_r1370140466
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix b/pkgs/os-specific/linux/bitcraze-udev-rules/default.nix
> @@ -0,0 +1,21 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {

No C compiler needed, and `rec` doesn't seem to be used

```suggestion
{ lib, stdenvNoCC, fetchurl }:

stdenvNoCC.mkDerivation {
```
