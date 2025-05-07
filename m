From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gysmo: init at 0.2.0
Date: Wed, 07 May 2025 14:34:31 +0000
Message-ID: <404903.rc2077782294@nixpkgs.nixlore.dev>
In-Reply-To: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev> <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903#discussion_r2077782294
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, go }:
> +
> +stdenv.mkDerivation rec {

I'm not very familiar with Go, but I guess we could use [`buildGoModule`](https://github.com/NixOS/nixpkgs/blob/a1ed2917098bb86886733f974d77df78f5251205/doc/languages-frameworks/go.section.md). It should also enable the tests automatically. ()

`rec` -> `(finalAttrs: {`, `"v${version}"` -> `"v{finalAttrs.version}"` was encouraged (#293452)
