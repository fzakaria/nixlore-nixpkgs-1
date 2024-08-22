From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet: august 2024 upgrades
Date: Thu, 22 Aug 2024 22:51:32 +0000
Message-ID: <335969.rc1728014745@nixpkgs.nixlore.dev>
In-Reply-To: <335969.rc1727997698@nixpkgs.nixlore.dev>
References: <335969@nixpkgs.nixlore.dev> <335969.rc1727997698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335969#discussion_r1728014745
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/patch-nupkgs.nix b/pkgs/development/compilers/dotnet/patch-nupkgs.nix
> @@ -34,6 +34,7 @@ in writeShellScriptBin "patch-nupkgs" (''
>        if [ "$magic" = $'\177ELF' ]; then return 0; else return 1; fi
>    }
>    cd "$1"
> +'' + lib.optionalString stdenv.isLinux ''

For VMR, packages weren't being patched on darwin before, but 9.0 now needs the ilcompiler fix below.

I suppose this could actually use `stdenv.hostPlatform.isElf`.
