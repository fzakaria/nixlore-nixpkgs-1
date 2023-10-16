From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 15:50:32 +0000
Message-ID: <261315.rc1360889689@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.d390a1bf6869@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.d390a1bf6869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360889689
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucc/default.nix b/pkgs/development/libraries/ucc/default.nix
> @@ -36,13 +47,15 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [ ]
>     ++ lib.optional enableSse41 "--with-sse41"
>     ++ lib.optional enableSse42 "--with-sse42"
>     ++ lib.optional enableAvx "--with-avx"
> -   ++ lib.optional enableCuda "--with-cuda=${cudatoolkit}";
> +   ++ lib.optionals enableCuda [ "--with-cuda=${cudatoolkit}" "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib" ]
> +   ++ lib.optionals enableRocm [ "--with-rocm=${rocm}" "--with-ucx=${lib.getDev ucx}" "--with-ucx-libdir=${ucx}/lib" ];

```suggestion
   ++ lib.optionals enableCuda [ "--with-cuda=${cudatoolkit}"]
   ++ lib.optionals enableRocm [ "--with-rocm=${rocm}"];
```
UCX should always be enabled on Linux
