From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Sat, 30 Mar 2024 21:04:58 +0000
Message-ID: <293576.rc1545496454@nixpkgs.nixlore.dev>
In-Reply-To: <293576.rc1545482480@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev> <293576.rc1545482480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#discussion_r1545496454
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20053,7 +20053,9 @@ with pkgs;
>  
>    vtable-dumper = callPackage ../development/tools/misc/vtable-dumper { };
>  
> -  wails = callPackage ../development/tools/wails { };
> +  wails = callPackage ../development/tools/wails {
> +    stdenv = gccStdenv;
> +  };

Thanks for asking, @wegank. When taking this on I did not want to switch the darwin build from gcc to clang without further investigation.
Yet local tests show that with `stdenv = if stdenv.isLinux then gccStdenv else stdenv;` wails also builds on aarch64-darwin. Although I haven't done any extensive testing with the resulting binary.
Anything in particular that would be worthwhile to test/scrutinize?

/ccc @ianmjones
