From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: pull CheckFunc fix from upstream
Date: Sat, 11 Jan 2025 08:20:21 +0000
Message-ID: <371161.rc1911929480@nixpkgs.nixlore.dev>
In-Reply-To: <371161.patch.df91541ff8dc@nixpkgs.nixlore.dev>
References: <371161@nixpkgs.nixlore.dev> <371161.patch.df91541ff8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371161#discussion_r1911929480
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rmlint/default.nix b/pkgs/tools/misc/rmlint/default.nix
> @@ -36,6 +37,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # pass through NIX_* environment variables to scons.
>      ./scons-nix-env.patch
> +    # fix #664
> +    (fetchpatch {
> +      url = "https://github.com/sahib/rmlint/commit/f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch";
> +      hash = "sha256-Z1q7MdBxMEYtfYhfdjYIBZK64zEhvvd8V2S+Jvp0naw=";

```suggestion
      hash = "sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=";
```

```
error: hash mismatch in fixed-output derivation '/nix/store/ajhyjg4i7c50mwg5zary9a2fr7lkxqwb-f0ca57ec907f7199e3670038d60b4702d1e1d8e2.patch.drv':
         specified: sha256-Z1q7MdBxMEYtfYhfdjYIBZK64zEhvvd8V2S+Jvp0naw=
            got:    sha256-715X+R2BcQIaUV76hoO+EXPfNheOfw4OIHsqSoruIUI=
error: 1 dependencies of derivation '/nix/store/jx6jjlcdyqmvbzrjdcxwkn7zqhgfpwzb-rmlint-2.10.2.drv' failed to build
```

The derivation outputs the build failure because the hash of this patch is wrong.
