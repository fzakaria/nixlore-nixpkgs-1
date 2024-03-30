From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: fix build on darwin
Date: Sat, 30 Mar 2024 22:35:27 +0000
Message-ID: <293576.rc1545506020@nixpkgs.nixlore.dev>
In-Reply-To: <293576.rc1545482480@nixpkgs.nixlore.dev>
References: <293576@nixpkgs.nixlore.dev> <293576.rc1545482480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293576#discussion_r1545506020
X-GitHub-Login: ianmjones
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

FYI, I tested without `stdenv = gccStdenv;` on x86_64-darwin, and apps would not compile with `wails`, not even the tiny default app created with the `svelte` template.
