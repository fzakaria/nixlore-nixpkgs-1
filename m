From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncons: init at 0.173.4
Date: Tue, 13 Feb 2024 20:22:54 +0000
Message-ID: <287518.rc1488530521@nixpkgs.nixlore.dev>
In-Reply-To: <287518.patch.7054c5744c14@nixpkgs.nixlore.dev>
References: <287518@nixpkgs.nixlore.dev> <287518.patch.7054c5744c14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287518#discussion_r1488530521
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub, cmake }:
> +
> +stdenv.mkDerivation rec {

I think the `finalAttrs` pattern should be used here, it allows for more effective overriding: https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
