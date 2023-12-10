From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-gammarelay-rs: init at 0.3.2
Date: Sun, 10 Dec 2023 21:01:31 +0000
Message-ID: <273383.rc1421815776@nixpkgs.nixlore.dev>
In-Reply-To: <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
References: <273383@nixpkgs.nixlore.dev> <273383.patch.3ba69a0eed98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273383#discussion_r1421815776
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-rs/package.nix b/pkgs/by-name/wl/wl-gammarelay-rs/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  stdenv,
> +}:
> +rustPlatform.buildRustPackage rec {

How this is usually styled. We don't really have an enforced style though (or at least an agreed-upon tool to handle this).

Also, `stdenv` is not needed (see below).

```suggestion
{ lib
, lib
, fetchFromGitHub
, rustPlatform
}:

rustPlatform.buildRustPackage rec {
```
