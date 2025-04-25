From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 09:58:16 +0000
Message-ID: <401446.rc2059940081@nixpkgs.nixlore.dev>
In-Reply-To: <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2059940081
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  flex,
> +  git,
> +  cudd,
> +  eigen,
> +  libzip ? null,
> +}:
> +
> +stdenv.mkDerivation rec {

`rec` is not needed in this case and its use generally discouraged. If you need to access derivation attributes, you can pass as function with a `finalAttrs` attribute to `mkDerivation` instead of an attribute set.

```suggestion
stdenv.mkDerivation {
```
