From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spot-automata: init at 2.16.2
Date: Wed, 25 Jun 2025 05:25:00 +0000
Message-ID: <419673.rc2165808229@nixpkgs.nixlore.dev>
In-Reply-To: <419673.r2956651997@nixpkgs.nixlore.dev>
References: <419673@nixpkgs.nixlore.dev> <419673.r2956651997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419673#discussion_r2165808229
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spot-tools/package.nix b/pkgs/by-name/sp/spot-tools/package.nix
> @@ -0,0 +1,30 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchurl,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Prefer such lambdas over rec whenever possible: https://nixos.org/manual/nixpkgs/stable/#sec-using-stdenv (before the second code block in that chapter)
