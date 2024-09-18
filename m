From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Wed, 18 Sep 2024 18:51:24 +0000
Message-ID: <341087.rc1765550001@nixpkgs.nixlore.dev>
In-Reply-To: <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev> <341087.patch.da83922fdd04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#discussion_r1765550001
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -1,67 +1,102 @@
> [...]
>    ];
>  
> -  installFlags = [ "destdir=$out" "manprefix=/share" ];
> +  nativeBuildInputs =
> +    [
> +      llvmPackages_latest.libllvm
> +      llvmPackages_latest.lld
> +      nasm

I believe NASM is only needed when building for x86
