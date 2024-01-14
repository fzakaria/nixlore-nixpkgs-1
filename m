From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aemu: restrict to supported platforms
Date: Sun, 14 Jan 2024 11:14:46 +0000
Message-ID: <280627.rc1451709300@nixpkgs.nixlore.dev>
In-Reply-To: <280627.patch.a80424a7021b@nixpkgs.nixlore.dev>
References: <280627@nixpkgs.nixlore.dev> <280627.patch.a80424a7021b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280627#discussion_r1451709300
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rutabaga_gfx/default.nix b/pkgs/development/libraries/rutabaga_gfx/default.nix
> @@ -13,9 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-0RJDKzeU7U6hc6CLKks8QcRs3fxN+/LYUbB0t6W790M=";
>    };
>  
> +  patches = [
> +    # Make gfxstream optional
> +    # https://chromium-review.googlesource.com/c/crosvm/crosvm/+/4860836
> +    (fetchpatch {
> +      url = "https://github.com/google/crosvm/commit/c3ad0e43eb12cbf737a6049e0134d483e337363f.patch";

Let's fetch this from upstream, not a mirror:

```suggestion
      url = "https://chromium.googlesource.com/crosvm/crosvm/+/c3ad0e43eb12cbf737a6049e0134d483e337363f%5E%21/?format=TEXT";
      decode = "base64 -d";
```
