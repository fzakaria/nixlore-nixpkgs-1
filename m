From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hellwal: init at 1.0.2
Date: Wed, 11 Dec 2024 21:15:07 +0000
Message-ID: <364360.rc1881013842@nixpkgs.nixlore.dev>
In-Reply-To: <364360.r2497024714@nixpkgs.nixlore.dev>
References: <364360@nixpkgs.nixlore.dev> <364360.r2497024714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364360#discussion_r1881013842
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hellwal/default.nix b/pkgs/applications/misc/hellwal/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fetchFromGitHub,
> +  makeWrapper,
> +}:
> +
> +let
> +  pkgs = import <nixpkgs> {};
> +in
> +pkgs.stdenv.mkDerivation rec {

Prefer `finalAttrs` over `rec` (see https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes)
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
