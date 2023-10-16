From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pmix_5: init at 5.0.1, {ucx,ucc,openmpi}: add rocm support
Date: Mon, 16 Oct 2023 15:52:01 +0000
Message-ID: <261315.rc1360891611@nixpkgs.nixlore.dev>
In-Reply-To: <261315.patch.d390a1bf6869@nixpkgs.nixlore.dev>
References: <261315@nixpkgs.nixlore.dev> <261315.patch.d390a1bf6869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261315#discussion_r1360891611
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ucc/default.nix b/pkgs/development/libraries/ucc/default.nix
> @@ -36,13 +47,15 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ libtool automake autoconf ];
>    buildInputs = [ ucx ]
> -    ++ lib.optional enableCuda cudatoolkit;
> +    ++ lib.optional enableCuda cudatoolkit
> +    ++ lib.optionals enableRocm rocmList;
>  
>    configureFlags = [ ]

```suggestion
  configureFlags = [ "--with-ucx=${lib.getDev ucx}" ]
```
