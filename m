From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnatprove: fix building with gcc 14
Date: Sat, 17 May 2025 09:47:44 +0000
Message-ID: <407720.rc2094074870@nixpkgs.nixlore.dev>
In-Reply-To: <407720.patch.4683dcb2d92f@nixpkgs.nixlore.dev>
References: <407720@nixpkgs.nixlore.dev> <407720.patch.4683dcb2d92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407720#discussion_r2094074870
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
> @@ -121,8 +121,8 @@ stdenv.mkDerivation {
>  
>    postPatch = ''
>      # gnat2why/gnat_src points to the GNAT sources
> -    tar xf ${gnat.cc.src} gcc-${gnat.cc.version}/gcc/ada
> -    mv gcc-${gnat.cc.version}/gcc/ada gnat2why/gnat_src
> +    tar xf ${gnat.cc.src} --wildcards gcc-*/gcc/ada

```suggestion
    tar xf ${gnat.cc.src} --wildcards 'gcc-*/gcc/ada'
```
