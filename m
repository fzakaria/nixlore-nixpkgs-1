From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: fix compilation with Yosys 0.37
Date: Sat, 27 Jan 2024 16:58:52 +0000
Message-ID: <283925.rc1468533009@nixpkgs.nixlore.dev>
In-Reply-To: <283925.patch.4fba3d0fa50b@nixpkgs.nixlore.dev>
References: <283925@nixpkgs.nixlore.dev> <283925.patch.4fba3d0fa50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283925#discussion_r1468533009
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/synlig.nix b/pkgs/development/compilers/yosys/plugins/synlig.nix
> @@ -29,6 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = false;  # we use all dependencies from nix
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Fixes https://github.com/chipsalliance/synlig/issues/2299
> +      name = "make-compile-for-yosys-0.37.patch";
> +      url = "https://github.com/chipsalliance/synlig/pull/2300/commits/3dd46d4769c20b6dd1163310f8e56560b351a211.patch";

```suggestion
      url = "https://github.com/chipsalliance/synlig/commit/3dd46d4769c20b6dd1163310f8e56560b351a211.patch";
```
We are getting http 406 on the old url.
