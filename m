From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace direct PR references to commits in patches
Date: Fri, 03 Jan 2025 21:29:37 +0000
Message-ID: <370724.rc1902181603@nixpkgs.nixlore.dev>
In-Reply-To: <370724.patch.b812c65f8baa@nixpkgs.nixlore.dev>
References: <370724@nixpkgs.nixlore.dev> <370724.patch.b812c65f8baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370724#discussion_r1902181603
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vaapi-intel-hybrid/package.nix b/pkgs/by-name/va/vaapi-intel-hybrid/package.nix
> @@ -26,9 +26,9 @@ stdenv.mkDerivation rec {
> [...]
>    patches = [
>      # driver_init: load libva-x11.so for any ABI version
> -    (fetchurl {
> -      url = "https://github.com/01org/intel-hybrid-driver/pull/26.diff";
> -      sha256 = "1ql4mbi5x1d2a5c8mkjvciaq60zj8nhx912992winbhfkyvpb3gx";
> +    (fetchpatch2 {
> +      url = "https://github.com/intel/intel-hybrid-driver/commit/b3b4d9a3a08d48bf6022723908a22255cc271ab7.diff";
> +      hash = "sha256-1mrZfufCJNXwqHJnpW2+BTuG6VcaSIdGt43ANmoPVzc=";

```diff
5c5
< @@ -105,6 +105,15 @@ media_output_dri_init (VADriverContextP ctx)
---
> @@ -105,6 +105,15 @@
21c21
< @@ -112,6 +121,7 @@ media_output_dri_init (VADriverContextP ctx)
---
> @@ -112,6 +121,7 @@
```
