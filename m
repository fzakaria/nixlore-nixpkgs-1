From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brill: init at 4.000.073
Date: Tue, 21 Nov 2023 06:56:07 +0000
Message-ID: <267038.rc1400101170@nixpkgs.nixlore.dev>
In-Reply-To: <267038.patch.5449b274d47b@nixpkgs.nixlore.dev>
References: <267038@nixpkgs.nixlore.dev> <267038.patch.5449b274d47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267038#discussion_r1400101170
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brill/package.nix b/pkgs/by-name/br/brill/package.nix
> @@ -0,0 +1,38 @@
> +{ lib, stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
`rec` can lead to infinite recursion and is thus discouraged where better solutions exist. `mkDerivation` also accepts a function as argument with an attribute set that can be overridden.
