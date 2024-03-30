From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Sat, 30 Mar 2024 22:37:48 +0000
Message-ID: <293576.rc1545506295@nixpkgs.nixlore.dev>
In-Reply-To: <293576.rc1545482480@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev> <293576.rc1545482480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#discussion_r1545506295
X-GitHub-Login: wegank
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

Ah, thanks for the info. Let's leave it as is.
