From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys-synlig: fix compilation with Yosys 0.37
Date: Fri, 26 Jan 2024 09:14:45 +0000
Message-ID: <283925.rc1467394327@nixpkgs.nixlore.dev>
In-Reply-To: <283925.patch.4fba3d0fa50b@nixpkgs.nixlore.dev>
References: <283925@nixpkgs.nixlore.dev> <283925.patch.4fba3d0fa50b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283925#discussion_r1467394327
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/synlig.nix b/pkgs/development/compilers/yosys/plugins/synlig.nix
> @@ -29,6 +30,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # Fixes https://github.com/chipsalliance/synlig/issues/2299
> +      name = "make-compile-for-yosys-0.37.patch";
> +      url = "https://github.com/chipsalliance/synlig/pull/2300/commits/3dd46d4769c20b6dd1163310f8e56560b351a211.patch";
> +      sha256 = "sha256-OP/2HA/Ukt6o5aKgoBk19P6T/33btU/x6VnoIVXct1g=";

```suggestion
      hash = "sha256-OP/2HA/Ukt6o5aKgoBk19P6T/33btU/x6VnoIVXct1g=";
```
